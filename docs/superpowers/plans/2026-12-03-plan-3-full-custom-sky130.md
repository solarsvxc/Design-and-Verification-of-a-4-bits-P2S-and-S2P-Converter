# Plan 3: Full-Custom SkyWater 130nm CMOS Schematic, Layout, DRC/LVS & PEX Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Design, lay out by horizontal abutment, verify (`Magic` DRC = 0, `Netgen` LVS = Match), and characterize (`ngspice` pre/post-layout) a custom static CMOS SkyWater 130nm cell library (`cmos_inv`, `cmos_mux2`, `cmos_dffr`) and hierarchical 4-bit PISO/SIPO cores (`bitslice_1bit`, `piso_core_4bit`, `sipo_core_4bit`, `loopback_core_4bit`).

**Architecture:** Every block is authored both as an `Xschem` transistor schematic (`.sch`/`.sym` using `sky130_fd_pr__nfet_01v8` and `pfet_01v8`) and as a deterministic `Magic` custom polygon layout (`.mag`/`.gds`) on a unified cell height ($4.00\,\mu\text{m}$ center-to-center `VPWR`–`VGND` `met1` rails with built-in `ntap`/`ptap` ties). A single reusable verification script enforces `Magic DRC == 0`, `Netgen LVS == Match`, and `ngspice` pre/post-layout functional PASS at each level before moving up the hierarchy.

**Tech Stack:** SkyWater 130nm (`sky130A`, `sky130_fd_pr`), Xschem, Magic VLSI (`sky130A.magicrc`), Netgen LVS (`sky130A_setup.tcl`), `ngspice` (KLU + `ngbehavior=hsa`), Python 3 / Bash.

**Spec:** `docs/superpowers/specs/2026-12-03-4bit-piso-sipo-design.md` (Sections 1, 2, 6, 7.2, 7.3, 8.3)

## Global Constraints

- Transistor sizing baseline: `sky130_fd_pr__pfet_01v8` ($L = 0.15\,\mu\text{m}$, $W = 1.00\,\mu\text{m}$) and `sky130_fd_pr__nfet_01v8` ($L = 0.15\,\mu\text{m}$, $W = 0.50\,\mu\text{m}$) at $V_{DD} = 1.8\text{ V}$.
- Unified horizontal-abutment pitch across all leaf cells: identical `VPWR` (top `met1` rail, $0.48\,\mu\text{m}$ wide), `VGND` (bottom `met1` rail, $0.48\,\mu\text{m}$ wide), continuous `nwell` band across `y`, internal `ntap`/`ptap` contacts in every leaf cell, and $\ge 0.17\,\mu\text{m}$ horizontal inset on non-rail `poly`/`li1`/`met1` shapes from left/right cell boundaries.
- Every cell (`cmos_inv`, `cmos_mux2`, `cmos_dffr`, `bitslice_1bit`, `piso_core_4bit`, `sipo_core_4bit`, `loopback_core_4bit`) must pass `drc count total == 0` in Magic and `Circuits match uniquely` in Netgen LVS.
- Port names of `bitslice_1bit`, `piso_core_4bit`, `sipo_core_4bit`, and `loopback_core_4bit` must match Spec Section 6.2 verbatim (`clk`, `rst_n`, `load_i`, `shift_en_i`, `p_data_i[3:0]`, `s_data_o`, `p_data_o[3:0]`, `VPWR`, `VGND`).

## Review Focus

1. **Sky130 contact-stack DRC (`licon`/`npc`/`li1`/`mcon`):** Painting raw `met1` over `ndiff`/`pdiff`/`poly` does not connect in Sky130; Magic layout scripts must paint abstract Magic contact types (`ndc`, `pdc`, `pc` + `viali`, `nsdc`, `psdc`, `m2c`) which auto-generate legal `licon`+`npc`+`li1`+`mcon` stacks, verified by `drc catchup; drc why` returning `0` errors (tested in Tasks 1–4).
2. **Xschem netlist missing `.subckt` header breaking Netgen LVS:** Always export schematics with `xschem -n -s -q -x --tcl "set top_subckt 1"` so the top cell emits `.subckt <cell> <ports> ... .ends` matching Magic's `ext2spice lvs` output (tested in Task 1).
3. **Floating MOSFET bulk (`B`) or missing well/substrate tap in LVS:** Connect all PMOS bulks to `VPWR` (`nsdc` inside `nwell`) and all NMOS bulks to `VGND` (`psdc` in substrate) in both Xschem and Magic; verify Netgen reports zero property/pin errors (tested in Task 1 and Task 2).
4. **Reset crowbar current or clock-feedthrough glitch in `cmos_dffr`:** Use gated `NAND2` feedback + tristate switches disabled cleanly when `RST_N = 0` so toggling `CLK` while `RST_N = 0` causes zero contention (`|I(VPWR)| < 1 uA` static after settling) and holds `Q = 0` (tested in Task 2).
5. **Boundary DRC violations when abutting adjacent cells (`bitslice_1bit` and 4-bit rows):** Test a 2-instance abutted pair in Magic DRC before building 4-bit/8-bit arrays to catch `li1`/`met1`/`poly` spacing violations across `x = 0` / `x = W_cell` early (tested in Task 3 and Task 4).

---

### Task 1: Full-Custom Verification Harness & `cmos_inv` Leaf Cell

**Files:**
- Create: `asic/full_custom/scripts/verify_cell.sh`
- Create: `asic/full_custom/xschem/cmos_inv.sch`
- Create: `asic/full_custom/xschem/cmos_inv.sym`
- Create: `asic/full_custom/magic/gen_cmos_inv.tcl`
- Test: `asic/full_custom/spice/tb_cmos_inv.spice`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `IIC-OSIC-TOOLS` (`xschem`, `magic`, `netgen`, `ngspice`) and `/foss/pdks/sky130A`.
- Produces:
  - `verify_cell.sh <cell_name>`: runs Xschem SPICE export (`--tcl "set top_subckt 1"`), Magic DRC check (`drc catchup; drc count total` must equal `0`) + `.gds` + `.lvs.spice` + `.pex.spice` (`ext2spice cthresh 0.01; ext2spice extresist on`), and Netgen LVS (`Circuits match uniquely`).
  - Verified `cmos_inv` (`A Y VPWR VGND`, 2 MOSFETs) setting the standard cell height ($4.00\,\mu\text{m}$) and rail geometry.

- [ ] **Step 1: Write `verify_cell.sh` and `tb_cmos_inv.spice`, then run on nonexistent `cmos_inv` to confirm failure**

In `tb_cmos_inv.spice`: test both `cmos_inv.sch.spice` (pre-layout) and `cmos_inv.pex.spice` (post-layout) at `1.8 V` with `10 fF` load; verify DC switching threshold $V_M \in [0.75\text{ V}, 1.05\text{ V}]$, `A=0 -> Y>1.79V`, `A=1.8V -> Y<0.01V`, and measure $t_{pLH}$ / $t_{pHL}$.

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-inv"`
Expected: FAIL (`cmos_inv.sch` / `cmos_inv.mag` missing).

- [ ] **Step 2: Author `cmos_inv.sch`, `cmos_inv.sym`, and `gen_cmos_inv.tcl`**

- `cmos_inv.sch`: 1 `pfet_01v8` ($W=1.00, L=0.15$, `S/B=VPWR`, `G=A`, `D=Y`) + 1 `nfet_01v8` ($W=0.50, L=0.15$, `S/B=VGND`, `G=A`, `D=Y`) + iopin `VPWR`, `VGND`, ipin `A`, opin `Y`.
- `gen_cmos_inv.tcl`: create `cmos_inv.mag` with cell height $4.00\,\mu\text{m}$ (`y = 0..4.00 um`), `VPWR`/`VGND` `met1` rails spanning full cell width, `nwell` across upper half, `nsdc`/`psdc` taps, `pfet`/`nfet` diffusion + shared `poly` gate (`A` on `met1` port), `li1`/`viali`/`met1` output `Y`, deterministic `port` indices `1..4`.

- [ ] **Step 3: Run `make fc-inv` on the VM and verify DRC = 0, LVS = Match, and Pre/Post `ngspice` PASS**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-inv"`
Expected: `DRC_ERRORS=0`, Netgen prints `Circuits match uniquely`, and `ngspice` logs `CMOS_INV_PRE: PASS` and `CMOS_INV_POST: PASS`.

- [ ] **Step 4: Commit**

```bash
git add asic/full_custom/scripts/verify_cell.sh asic/full_custom/xschem/cmos_inv.* asic/full_custom/magic/gen_cmos_inv.tcl asic/full_custom/spice/tb_cmos_inv.spice sim/Makefile
git commit -m "feat(full-custom): add verification harness and DRC/LVS-clean cmos_inv leaf cell"
```

---

### Task 2: Static Tristate `cmos_mux2` & Async-Reset Master-Slave `cmos_dffr` Leaf Cells

**Files:**
- Create: `asic/full_custom/xschem/cmos_mux2.sch`, `asic/full_custom/xschem/cmos_mux2.sym`
- Create: `asic/full_custom/magic/gen_cmos_mux2.tcl`
- Create: `asic/full_custom/xschem/cmos_dffr.sch`, `asic/full_custom/xschem/cmos_dffr.sym`
- Create: `asic/full_custom/magic/gen_cmos_dffr.tcl`
- Test: `asic/full_custom/spice/tb_cmos_mux2.spice`, `asic/full_custom/spice/tb_cmos_dffr.spice`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `verify_cell.sh` and rail/well pitch from Task 1 (`4.00 um` height).
- Produces:
  - `cmos_mux2` (`D0 D1 S Y VPWR VGND`, 12 static MOSFETs: `inv(S)->SB`, 2 clocked/tristate inverting branches selecting `D0` when `S=0` / `D1` when `S=1` into internal node `YB`, followed by output restoring inverter `YB->Y` for full $0\text{–}1.8\text{ V}$ swing and buffered output drive).
  - `cmos_dffr` (`CLK RST_N D Q VPWR VGND`, 24 static MOSFETs: internal `CLKB`/`CLK_BUF` pair + Master static latch with `NAND2(QM_int, RST_N)` async clear + Slave static latch with `NAND2(..., RST_N)` async clear driving `Q = 0` immediately when `RST_N = 0`).

- [ ] **Step 1: Write failing SPICE testbenches `tb_cmos_mux2.spice` and `tb_cmos_dffr.spice`**

- `tb_cmos_mux2.spice`: sweep all 8 `(S, D0, D1)` truth-table states on `.pex.spice`; assert full rail restoration (`Y > 1.78 V` for `1`, `Y < 0.02 V` for `0` — zero $V_{th}$ drop).
- `tb_cmos_dffr.spice`: test on `.pex.spice`: (1) async `RST_N = 0` mid-cycle clears `Q < 0.02 V` within `< 500 ps` even while `CLK` toggles 3 times and `D = 1.8 V`, checking steady-state `|I(VPWR)| < 1 uA` (no reset contention); (2) rising-edge `CLK` captures `D=1` and `D=0` while holding steady on falling edge and `CLK` high/low levels.

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-leaf"`
Expected: FAIL (`cmos_mux2` / `cmos_dffr` files missing).

- [ ] **Step 2: Implement `cmos_mux2` & `cmos_dffr` schematics (`.sch`/`.sym`) and Magic generators (`gen_cmos_mux2.tcl`, `gen_cmos_dffr.tcl`)**

Keep exact $4.00\,\mu\text{m}$ rail pitch, `nwell` height, internal `nsdc`/`psdc` taps, and $\ge 0.17\,\mu\text{m}$ side boundary clearance on signal shapes so both cells abut seamlessly with `cmos_inv` and each other. Route internal cross-overs using `poly`/`li1`/`met1` (reserving `met2` minimally where needed with clean `m2c` vias).

- [ ] **Step 3: Run `make fc-leaf` on the VM and verify DRC = 0, LVS = Match, and Pre/Post `ngspice` PASS for both cells**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-leaf"`
Expected: Both `cmos_mux2` and `cmos_dffr` report `DRC_ERRORS=0`, `Circuits match uniquely`, and `CMOS_MUX2_POST: PASS` / `CMOS_DFFR_POST: PASS`.

- [ ] **Step 4: Commit**

```bash
git add asic/full_custom/xschem/cmos_mux2.* asic/full_custom/xschem/cmos_dffr.* asic/full_custom/magic/gen_cmos_mux2.tcl asic/full_custom/magic/gen_cmos_dffr.tcl asic/full_custom/spice/tb_cmos_mux2.spice asic/full_custom/spice/tb_cmos_dffr.spice sim/Makefile
git commit -m "feat(full-custom): implement DRC/LVS-clean cmos_mux2 and cmos_dffr static CMOS leaf cells"
```

---

### Task 3: Horizontal-Abutment `bitslice_1bit` Macro (`cmos_mux2` + `cmos_dffr`)

**Files:**
- Create: `asic/full_custom/xschem/bitslice_1bit.sch`, `asic/full_custom/xschem/bitslice_1bit.sym`
- Create: `asic/full_custom/magic/gen_bitslice_1bit.tcl`
- Test: `asic/full_custom/spice/tb_bitslice_1bit.spice`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `cmos_mux2` and `cmos_dffr` from Task 2.
- Produces: `bitslice_1bit` (`clk rst_n sel_i in0_i in1_i q_o VPWR VGND`, 36 MOSFETs) verified standalone AND verified for 2-way horizontal abutment DRC cleanliness.

- [ ] **Step 1: Write failing `tb_bitslice_1bit.spice` and 2x-abutment DRC check**

In `tb_bitslice_1bit.spice`: verify `sel_i=0` latches `in0_i` on `posedge clk`, `sel_i=1` latches `in1_i` on `posedge clk`, and `rst_n=0` clears `q_o` asynchronously on post-layout `.pex.spice`.

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-bitslice"`
Expected: FAIL (`bitslice_1bit` missing).

- [ ] **Step 2: Build `bitslice_1bit` in Xschem and Magic (`gen_bitslice_1bit.tcl`)**

Place `u_mux` (`cmos_mux2`) at `x = 0` and `u_dff` (`cmos_dffr`) abutted directly at `x = W_mux` so `VPWR`, `VGND`, and `nwell` merge seamlessly; wire `u_mux.Y -> u_dff.D` on `met1`/`met2`; expose pins `clk`, `rst_n`, `sel_i`, `in0_i`, `in1_i`, `q_o` on `met2` vertical tracks for clean array bus routing. Also run a temporary 2-instance abutment check (`slice_0` + `slice_1`) inside Tcl asserting `drc count total == 0`.

- [ ] **Step 3: Run `make fc-bitslice` and confirm DRC = 0, LVS = Match, 2x-abutment DRC = 0, and `ngspice` PASS**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-bitslice"`
Expected: `DRC_ERRORS=0`, `ABUT2_DRC_ERRORS=0`, `Circuits match uniquely`, and `BITSLICE_POST: PASS`.

- [ ] **Step 4: Commit**

```bash
git add asic/full_custom/xschem/bitslice_1bit.* asic/full_custom/magic/gen_bitslice_1bit.tcl asic/full_custom/spice/tb_bitslice_1bit.spice sim/Makefile
git commit -m "feat(full-custom): build abutted bitslice_1bit macro with clean DRC, LVS, and PEX"
```

---

### Task 4: 4-Bit Array Macros (`piso_core_4bit`, `sipo_core_4bit`, `loopback_core_4bit`)

**Files:**
- Create: `asic/full_custom/xschem/piso_core_4bit.sch`, `asic/full_custom/xschem/piso_core_4bit.sym`
- Create: `asic/full_custom/xschem/sipo_core_4bit.sch`, `asic/full_custom/xschem/sipo_core_4bit.sym`
- Create: `asic/full_custom/xschem/loopback_core_4bit.sch`
- Create: `asic/full_custom/magic/gen_cores_4bit.tcl`
- Test: `asic/full_custom/spice/tb_fc_loopback_post.spice`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `bitslice_1bit` from Task 3.
- Produces:
  - DRC/LVS-clean GDSII (`asic/full_custom/results/loopback_core_4bit.gds`, `piso_core_4bit.gds`, `sipo_core_4bit.gds`) and `.pex.spice` for all three 4-bit macros.
  - `asic/full_custom/results/loopback_core_4bit.pex.spice` with standardized port order (`clk rst_n load_i shift_en_i p_data_i[3] p_data_i[2] p_data_i[1] p_data_i[0] s_data_o p_data_o[3] p_data_o[2] p_data_o[1] p_data_o[0] VPWR VGND`) matching Plan 2 Task 2 for Plan 4 benchmarking, plus exact bounding-box area report `fc_area.json`.

- [ ] **Step 1: Write failing post-layout testbench `tb_fc_loopback_post.spice`**

Use the exact same stimulus sequence as Plan 2 (`100 MHz` `clk`, `1.8 V`, `10 fF` loads, async reset, `4'b1011` then `4'b0101` plus `shift_en_i = 0` hold pause test) against `asic/full_custom/results/loopback_core_4bit.pex.spice`.

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-cores"`
Expected: FAIL (`loopback_core_4bit` Full-Custom files missing).

- [ ] **Step 2: Build `piso_core_4bit`, `sipo_core_4bit`, and `loopback_core_4bit` in Xschem and Magic (`gen_cores_4bit.tcl`)**

- `piso_core_4bit`: 1 row of 4 abutted `bitslice_1bit` (`x = 0, W, 2W, 3W`), horizontal `met2`/`met1` buses for `clk`, `rst_n`, `load_i`, shift chain `q[3]->in0[2]`, `q[2]->in0[1]`, `q[1]->in0[0]`, `in0[3]` tied to `VGND`, `s_data_o = q[0]`.
- `sipo_core_4bit`: 1 row of 4 abutted `bitslice_1bit`, horizontal buses for `clk`, `rst_n`, `shift_en_i`, local hold feedback `q[i]->in0[i]`, shift chain `s_data_i->in1[3]`, `q[3]->in1[2]`, `q[2]->in1[1]`, `q[1]->in1[0]`, `p_data_o[3:0] = q[3:0]`.
- `loopback_core_4bit`: 2 stacked rows (`piso_core_4bit` flipped/placed above `sipo_core_4bit` sharing a `VPWR` or `VGND` rail by vertical abutment to minimize area, or compact 2-row channel) routing `piso.s_data_o -> sipo.s_data_i` and shared `clk`/`rst_n`/`VPWR`/`VGND`; export core bounding-box dimensions (`um x um` and `um^2`) to `asic/full_custom/results/fc_area.json`.

- [ ] **Step 3: Run `make fc-cores` on the VM and verify DRC = 0, LVS = Match on all 3 macros + Post-layout `ngspice` PASS**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make fc-cores"`
Expected:
- `piso_core_4bit`, `sipo_core_4bit`, and `loopback_core_4bit` each pass `DRC_ERRORS=0` and `Circuits match uniquely`.
- `ngspice -b` on `loopback_core_4bit.pex.spice` logs `FC_POST_SPICE: PASS` with correct `4'b1011`, `4'b0101`, and `shift_en_i=0` hold waveforms.

- [ ] **Step 4: Sync Full-Custom GDS/mag/sch/PEX/reports back to repo and commit**

```bash
git add asic/full_custom/xschem/*_core_4bit.* asic/full_custom/magic/gen_cores_4bit.tcl asic/full_custom/spice/tb_fc_loopback_post.spice asic/full_custom/results/ sim/Makefile
git commit -m "feat(full-custom): complete 4-bit PISO, SIPO, and loopback_core_4bit custom layouts with clean DRC/LVS/PEX"
```
