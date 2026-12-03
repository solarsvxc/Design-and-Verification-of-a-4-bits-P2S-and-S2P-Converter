# Plan 2: Semi-Custom SkyWater 130nm RTL-to-GDSII & Post-Layout Verification Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement the automated Semi-Custom ASIC RTL-to-GDSII flow (`sky130_fd_sc_hd`, $V_{DD} = 1.8\text{ V}$) for both `loopback_core_4bit` and `converter_top`, achieving clean DRC, LVS, multi-corner STA, and post-layout parasitic `ngspice` verification.

**Architecture:** `LibreLane` (OpenLane 2 inside `IIC-OSIC-TOOLS`, falling back to `openlane`) drives `Yosys` synthesis, `OpenROAD` floorplan/PDN/placement/CTS/routing, `OpenSTA` multi-corner timing, `Magic` GDS/DRC, and `Netgen` LVS. A dedicated `Magic` batch Tcl script extracts flat transistor + RC parasitic netlists (`.pex.spice`) from `loopback_core_4bit.gds` for post-layout `ngspice` simulation and Plan 4 PPA benchmarking.

**Tech Stack:** SkyWater 130nm (`sky130A`, `sky130_fd_sc_hd`), LibreLane / OpenLane 2, Yosys, OpenROAD, OpenSTA, Magic VLSI, Netgen LVS, `ngspice` (KLU + `ngbehavior=hsa`), Python 3.

**Spec:** `docs/superpowers/specs/2026-12-03-4bit-piso-sipo-design.md` (Sections 1, 5, 7.2, 7.3, 8.2)

## Global Constraints

- Standard-cell library: `sky130_fd_sc_hd` at nominal `1.80 V`, `25 C` (`nom_tt_025C_1v80`) for baseline PEX/PPA, plus full multi-corner STA signoff (`CLOCK_PERIOD = 10.0` ns / `100 MHz`).
- Mandatory physical signoff gates on both `loopback_core_4bit` and `converter_top`: `magic__drc_error__count == 0`, `netgen__lvs_error__count == 0`, `route__antenna_violation__count == 0`, `timing__setup__wns >= 0.0`, and `timing__hold__wns >= 0.0`.
- All runs execute in native Linux `ext4` (`~/vlsi_work/vlsi-1`) via `sim/Makefile`; only compact signoff artifacts (`*.gds`, `*.pnl.v`, `*.pex.spice`, `metrics.json`, `*.rpt`) sync back to `/mnt/hgfs/vlsi-1/asic/semi_custom/results/`.

## Review Focus

1. **PDN strap pitch failure (`PDN-0179`) on tiny 16-cell `loopback_core_4bit`:** Relative core sizing shrinks the die below Sky130 `met4`/`met5` strap pitch; use explicit `FP_SIZING: "absolute"` (`DIE_AREA: [0, 0, 60, 60]`, compact `FP_PDN_VPITCH` / `FP_PDN_HPITCH: 15.0`, `FP_PDN_VWIDTH` / `FP_PDN_HWIDTH: 1.6`) and record `design__instance__area` (active standard-cell area excluding empty floorplan halo) for fair Plan 4 comparison (tested in Task 1).
2. **Shift-register hold-time failure (`q[i] -> mux -> d[i-1]`):** Adjacent flip-flops have near-zero combinational delay; assert `timing__hold__wns >= 0.0` across `min_ff` corners after OpenROAD hold-buffer insertion (tested in Task 1 and Task 3).
3. **False LVS mismatch from physical-only cells (`decap`, `fill`, `tapvpwrvgnd`):** Standalone `Netgen` verification must compare Magic's extracted LVS SPICE against the powered post-PnR Verilog netlist (`*.pnl.v` + `sky130_fd_sc_hd.spice`), never the pre-PnR synthesis netlist (`*.nl.v`) (tested in Task 1 and Task 3).
4. **Magic GDS-to-PEX transistor flattening & bus port naming (`p_data_i[0]` vs `p_data_i_0_`):** Reading `.def` + `.gds` in Magic for parasitic RC extraction must preserve exact subcircuit port order (`clk rst_n load_i shift_en_i p_data_i[3] ... VGND VPWR`) and extract `sky130_fd_pr` FETs with parasitic `R`/`C` rather than blackbox standard-cell stubs (tested in Task 2).
5. **`ngspice` stalling or failing on `sky130.lib.spice`:** Enforce `.spiceinit` with `set ngbehavior=hsa` and `set ng_nomodcheck` plus `.option klu` so `ngspice -b` finishes in seconds with zero convergence errors (tested in Task 2).

---

### Task 1: `loopback_core_4bit` Semi-Custom RTL-to-GDSII Signoff (`LibreLane`)

**Files:**
- Create: `asic/semi_custom/loopback_core_4bit/config.json`
- Create: `asic/semi_custom/scripts/run_librelane.sh`
- Create: `asic/semi_custom/scripts/check_signoff.py`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `rtl/bitslice_1bit.v`, `rtl/piso_core_4bit.v`, `rtl/sipo_core_4bit.v`, `rtl/loopback_core_4bit.v` from Plan 1.
- Produces: `asic/semi_custom/results/loopback_core_4bit/` containing `loopback_core_4bit.gds`, `loopback_core_4bit.def`, `loopback_core_4bit.pnl.v`, `metrics.json`, and `signoff_summary.txt`.

- [ ] **Step 1: Write `asic/semi_custom/scripts/check_signoff.py` verification gate first**

Write `check_signoff.py <metrics.json> <design_name>` that parses `LibreLane` `metrics.json` and exits non-zero unless all 5 conditions hold:
- `magic__drc_error__count == 0`
- `klayout__drc_error__count == 0` (if present)
- `netgen__lvs_error__count == 0`
- `route__antenna_violation__count == 0`
- `timing__setup__wns >= 0.0` and `timing__hold__wns >= 0.0`
Also print `design__instance__area`, `design__die__area`, `design__instance__count__stdcell`, setup WNS, hold WNS, and internal/switching/leakage power.

- [ ] **Step 2: Run `check_signoff.py` on missing metrics to confirm it fails cleanly**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make check-semi-core"`
Expected: FAIL (`metrics.json not found`).

- [ ] **Step 3: Create `asic/semi_custom/loopback_core_4bit/config.json` and `asic/semi_custom/scripts/run_librelane.sh`**

In `config.json`:
- `"DESIGN_NAME": "loopback_core_4bit"`
- `"VERILOG_FILES": ["dir::../../../rtl/bitslice_1bit.v", "dir::../../../rtl/piso_core_4bit.v", "dir::../../../rtl/sipo_core_4bit.v", "dir::../../../rtl/loopback_core_4bit.v"]`
- `"CLOCK_PORT": "clk"`, `"CLOCK_PERIOD": 10.0`
- `"FP_SIZING": "absolute"`, `"DIE_AREA": [0, 0, 60, 60]`, `"FP_PDN_VPITCH": 15.0`, `"FP_PDN_HPITCH": 15.0`, `"FP_PDN_VWIDTH": 1.6`, `"FP_PDN_HWIDTH": 1.6`, `"FP_PDN_VOFFSET": 5.0`, `"FP_PDN_HOFFSET": 5.0`.

In `run_librelane.sh <design_dir>`: invoke `librelane --manual-pdk --pdk-root /foss/pdks -p sky130A --run-tag signoff config.json` (detecting `librelane` or `openlane` binary inside `IIC-OSIC-TOOLS`), then copy `.gds`, `.def`, `.pnl.v`, `.spef`, and `final/metrics.json` into `asic/semi_custom/results/<design>/`.

- [ ] **Step 4: Execute `make semi-core` on the VM and verify `check_signoff.py` passes**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make semi-core check-semi-core"`
Expected: `LibreLane` completes GDSII generation; `check_signoff.py` prints `DRC=0 LVS=0 ANTENNA=0 SETUP_WNS>=0 HOLD_WNS>=0 — SIGNOFF PASS`.

- [ ] **Step 5: Commit**

```bash
git add asic/semi_custom/loopback_core_4bit/config.json asic/semi_custom/scripts/run_librelane.sh asic/semi_custom/scripts/check_signoff.py sim/Makefile
git commit -m "feat(semi-custom): implement Sky130 RTL-to-GDSII signoff flow for loopback_core_4bit"
```

---

### Task 2: `loopback_core_4bit` Magic RC Parasitic Extraction & Post-Layout `ngspice` Verification

**Files:**
- Create: `asic/semi_custom/scripts/extract_pex_magic.tcl`
- Create: `asic/semi_custom/spice/.spiceinit`
- Create: `asic/semi_custom/spice/tb_semi_core_post.spice`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `asic/semi_custom/results/loopback_core_4bit/loopback_core_4bit.gds` and `.def`.
- Produces: `asic/semi_custom/results/loopback_core_4bit/loopback_core_4bit.pex.spice` (flat transistor + parasitic `R`/`C` subcircuit with standardized port order: `clk rst_n load_i shift_en_i p_data_i[3] p_data_i[2] p_data_i[1] p_data_i[0] s_data_o p_data_o[3] p_data_o[2] p_data_o[1] p_data_o[0] VPWR VGND`) for Plan 4 benchmarking.

- [ ] **Step 1: Write `.spiceinit` and failing post-layout testbench `tb_semi_core_post.spice`**

In `asic/semi_custom/spice/.spiceinit`: set `set ngbehavior=hsa` and `set ng_nomodcheck`.
In `tb_semi_core_post.spice`:
- Include `.lib "/foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice" tt` and `.include "../../results/loopback_core_4bit/loopback_core_4bit.pex.spice"`.
- Enable `.option klu`. Drive `VPWR = 1.8V`, `VGND = 0V`, `100 MHz` `clk` (`10 ns` period, `100 ps` rise/fall), `10 fF` load caps on `s_data_o` and `p_data_o[3:0]`.
- Stimulus sequence: async reset `rst_n = 0 -> 1.8V`, load `4'b1011` (`4'hB`) for 1 cycle, shift 4 cycles (`shift_en_i = 1.8V`), then load `4'b0101` (`4'h5`) and shift 4 cycles.
- In `.control` block: `tran 20p 120n`, use `meas tran` to sample `v(p_data_o_3..0)` after each 4-cycle frame and `t_clk2q`, write `PASS`/`FAIL` status to `semi_post_sim.log`, and `quit`.

- [ ] **Step 2: Run `sim-semi-spice` before extraction to verify failure**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make sim-semi-spice"`
Expected: FAIL (`loopback_core_4bit.pex.spice: cannot open file`).

- [ ] **Step 3: Implement `asic/semi_custom/scripts/extract_pex_magic.tcl` to generate `.pex.spice`**

In `extract_pex_magic.tcl` (invoked with `magic -dnull -noconsole -rcfile $PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc`):
- Read GDSII (`gds read loopback_core_4bit.gds`), `load loopback_core_4bit`, flatten or extract transistor-level hierarchy (`flatten loopback_core_4bit_flat; load loopback_core_4bit_flat` while preserving port labels from DEF/GDS), assign deterministic port numbers `1..15` matching the interface order above, run `extract all`, `ext2sim labels on`, `ext2sim`, `extresist tolerance 10`, `ext2spice lvs`, `ext2spice cthresh 0.01`, `ext2spice extresist on`, `ext2spice -o loopback_core_4bit.pex.spice`.
- Verify the resulting `.pex.spice` contains `sky130_fd_pr__nfet_01v8` / `pfet_01v8` devices and parasitic `C` elements.

- [ ] **Step 4: Run extraction and `ngspice` post-layout verification (`make pex-semi-core sim-semi-spice`)**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make pex-semi-core sim-semi-spice"`
Expected:
- `loopback_core_4bit.pex.spice` generated cleanly.
- `ngspice -b` finishes in `< 60 s`, confirms `p_data_o` settles to `4'b1011` ($>1.7\text{ V}$ for `1`, $<0.1\text{ V}$ for `0`) after frame 1 and `4'b0101` after frame 2, logs `SEMI_POST_SPICE: PASS`, and prints measured `t_clk2q` and average dynamic current.

- [ ] **Step 5: Commit**

```bash
git add asic/semi_custom/scripts/extract_pex_magic.tcl asic/semi_custom/spice/.spiceinit asic/semi_custom/spice/tb_semi_core_post.spice sim/Makefile
git commit -m "feat(semi-custom): add Magic RC parasitic extraction and ngspice post-layout test for loopback_core_4bit"
```

---

### Task 3: `converter_top` Full-System Semi-Custom RTL-to-GDSII Signoff

**Files:**
- Create: `asic/semi_custom/converter_top/config.json`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `rtl/piso_4bit.v`, `rtl/sipo_4bit.v`, `rtl/converter_top.v` from Plan 1; `run_librelane.sh` and `check_signoff.py` from Task 1.
- Produces: `asic/semi_custom/results/converter_top/` (`converter_top.gds`, `converter_top.pnl.v`, `metrics.json`, standalone `netgen_lvs.rpt`).

- [ ] **Step 1: Add `check-semi-top` target in `sim/Makefile` and verify it fails before running PnR**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make check-semi-top"`
Expected: FAIL (`asic/semi_custom/results/converter_top/metrics.json` missing).

- [ ] **Step 2: Create `asic/semi_custom/converter_top/config.json`**

Configure `converter_top` (`18` DFFs + ~45 logic cells):
- `"DESIGN_NAME": "converter_top"`
- `"VERILOG_FILES": ["dir::../../../rtl/piso_4bit.v", "dir::../../../rtl/sipo_4bit.v", "dir::../../../rtl/converter_top.v"]`
- `"CLOCK_PORT": "clk"`, `"CLOCK_PERIOD": 10.0`
- `"FP_SIZING": "absolute"`, `"DIE_AREA": [0, 0, 85, 85]` (with `FP_PDN_VPITCH: 20.0`, `FP_PDN_HPITCH: 20.0`, `FP_PDN_VWIDTH: 1.6`, `FP_PDN_HWIDTH: 1.6`).

- [ ] **Step 3: Run `make semi-top check-semi-top` on the VM and verify clean signoff + standalone Netgen LVS check**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make semi-top check-semi-top"`
Expected:
- `converter_top.gds` generated; `check_signoff.py` reports `DRC=0 LVS=0 ANTENNA=0 SETUP_WNS>=0 HOLD_WNS>=0 — SIGNOFF PASS`.
- Standalone `netgen -batch lvs` comparing Magic-extracted LVS SPICE against `converter_top.pnl.v` + `sky130_fd_sc_hd.spice` outputs `Circuits match uniquely`.

- [ ] **Step 4: Sync compact Semi-Custom results back to `/mnt/hgfs/vlsi-1` and commit**

```bash
git add asic/semi_custom/converter_top/config.json asic/semi_custom/results/ sim/Makefile
git commit -m "feat(semi-custom): complete full-system converter_top RTL-to-GDSII signoff on Sky130"
```
