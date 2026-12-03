# Plan 1: Linux VMware Environment & Digital RTL Verification Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Set up seamless SSH + VMware Shared Folder execution into `IIC-OSIC-TOOLS` on the Linux VM and implement, lint, and verify all Layer 1 (Bit-Slice Core) and Layer 2 (Handshake System) Verilog-2001 RTL modules.

**Architecture:** Source files live on Windows (`e:\Project\vlsi-1`, mounted at `/mnt/hgfs/vlsi-1` in the Linux VM) with forced LF line endings, while `sim/Makefile` syncs them over SSH to a native Linux `ext4` workdir (`~/vlsi_work/vlsi-1`) and runs `verilator` and `iverilog` inside `hpretl/iic-osic-tools`. Hardware is split into a regular `bitslice_1bit`-based 4-bit core (`loopback_core_4bit`, shared 1-to-1 with Semi-Custom and Full-Custom) and the parameterized `valid`/`ready` `converter_top`.

**Tech Stack:** Verilog-2001 (IEEE 1364-2001), SystemVerilog-2012 (testbench), Icarus Verilog (`iverilog`/`vvp`), Verilator (`--lint-only -Wall`), GTKWave, Docker (`hpretl/iic-osic-tools`), OpenSSH, GNU Make, `rsync`.

**Spec:** `docs/superpowers/specs/2026-12-03-4bit-piso-sipo-design.md` (Sections 1, 2, 3, 4, 7.1, 7.3, 8.1)

## Global Constraints

- Strict IEEE 1364-2001 synthesizable RTL in `rtl/*.v` (use internal `function integer clog2` instead of `$clog2`; no SystemVerilog keywords in `rtl/*.v`).
- Zero errors and zero warnings under `verilator --lint-only -Wall` across `LSB_FIRST=1`, `LSB_FIRST=0`, and `DATA_WIDTH >= 2` (default `4`).
- Active-low asynchronous reset (`negedge rst_n`) and single rising-edge clock (`posedge clk`) across all sequential elements.
- Layer 1 core modules (`bitslice_1bit`, `piso_core_4bit`, `sipo_core_4bit`, `loopback_core_4bit`) must keep exact port names matching Full-Custom and Semi-Custom SPICE subcircuits.
- No EDA build artifacts or `sky130A` symlinks created directly inside `/mnt/hgfs/...`; all tool runs execute in `~/vlsi_work/vlsi-1` on native Linux `ext4`.

## Review Focus

1. **Windows CRLF line endings breaking Linux/Docker shell & Tcl scripts:** Enforce `* text=auto eol=lf` in `.gitattributes` and verify `file` / `head` inside the VM shows no `\r` bytes (tested in Task 1).
2. **Asynchronous reset asserted mid-clock-cycle (`#3 rst_n = 1'b0`):** Both `loopback_core_4bit` and `converter_top` must clear outputs immediately before the next `posedge clk` without waiting for a clock edge (tested in Task 2 and Task 3).
3. **`sipo_core_4bit` state corruption during `shift_en_i = 0` gaps:** Interleaving multi-cycle `shift_en_i = 0` pauses between serial bits must hold `q[3:0]` steady via MUX feedback and assemble the exact 4-bit LSB-first word on the 4th enabled clock (tested in Task 2).
4. **Verilator `WIDTH` lint warning on `bit_cnt_q + 1` and non-default `DATA_WIDTH = 8`:** Incrementing `bit_cnt_q` with `1'b1` or comparing against `DATA_WIDTH - 1` (32-bit integer) triggers `WIDTH` warnings in `verilator -Wall` unless sized explicitly with `localparam [CNT_W-1:0] LAST_BIT = DATA_WIDTH - 1` and `{{(CNT_W-1){1'b0}}, 1'b1}` (tested in Task 3).
5. **SIPO frame misalignment after mid-frame reset:** Asserting `rst_n = 0` after 2 shifted bits and starting a new 4-bit frame immediately after reset release must produce `rx_p_valid_o` on bit 4 of the new frame, never bit 2 (tested in Task 3).

---

### Task 1: Git Line-Ending Guard, VMware Setup Script & Remote Makefile Runner

**Files:**
- Create: `.gitignore`
- Create: `.gitattributes`
- Create: `sim/env.mk`
- Create: `sim/setup_vm.sh`
- Create: `sim/Makefile`

**Interfaces:**
- Consumes: Windows OpenSSH `ssh` client and VMware Shared Folder mount on the Linux guest.
- Produces:
  - `sim/env.mk` variables: `VM_SSH_HOST ?= ubuntu@192.168.x.x`, `VM_SHARE_DIR ?= /mnt/hgfs/vlsi-1`, `VM_WORK_DIR ?= ~/vlsi_work/vlsi-1`, `IIC_IMAGE ?= hpretl/iic-osic-tools:latest`, `PDK ?= sky130A`.
  - `sim/Makefile` targets: `vm-check`, `vm-setup`, `vm-sync`, `lint`, `sim-core`, `sim-top`, `sim-all`, `fetch-waves`.

- [ ] **Step 1: Create `.gitattributes`, `.gitignore`, `sim/env.mk`, `sim/setup_vm.sh`, and `sim/Makefile`**

Configure `.gitattributes` with `* text=auto eol=lf` (and `*.bat text eol=crlf`). Ignore `*.vcd`, `*.vvp`, `*.out`, `*.log`, `asic/**/runs/`, `work/` in `.gitignore`.

In `sim/setup_vm.sh` (bash, `set -euo pipefail`):
- Check `/mnt/hgfs` mount visibility (`ls -la "${VM_SHARE_DIR:-/mnt/hgfs/vlsi-1}"`).
- Install `docker.io` and `rsync` via `sudo apt-get` if missing; ensure `$USER` is in group `docker`.
- Pull `${IIC_IMAGE:-hpretl/iic-osic-tools:latest}` and run a non-interactive container check printing versions of `iverilog -V`, `verilator --version`, `yosys -V`, `magic --version`, `netgen -batch quit`, `ngspice -v`, `xschem -v`, and verifying `$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice` exists inside `/foss/pdks`.

In `sim/Makefile`:
- Include `env.mk`.
- Define reusable macro/recipe `RUN_IN_IIC` that runs via `ssh $(VM_SSH_HOST)`:
  1. `mkdir -p $(VM_WORK_DIR) && rsync -a --delete --exclude='.git' $(VM_SHARE_DIR)/ $(VM_WORK_DIR)/`
  2. `docker run --rm -u $$(id -u):$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=/foss/pdks -v $(VM_WORK_DIR):/foss/designs/vlsi-1 -w /foss/designs/vlsi-1 $(IIC_IMAGE) bash -lc "<cmd>"`
- Add `check-lf` check rejecting `\r` in `sim/*.sh` and `asic/**/*.sh`.

- [ ] **Step 2: Verify SSH connectivity and run `vm-setup` against the Linux VM**

Update `VM_SSH_HOST` and `VM_SHARE_DIR` in `sim/env.mk` (or pass on CLI) once VMware guest IP/share is active, then run from PowerShell:
Run: `ssh <VM_SSH_HOST> "bash /mnt/hgfs/vlsi-1/sim/setup_vm.sh"`
Expected: Container pulls/starts cleanly, prints tool versions (`Icarus Verilog`, `Verilator`, `Yosys`, `Magic`, `Netgen`, `ngspice`), confirms `/foss/pdks/sky130A` exists, and exits `0`.

- [ ] **Step 3: Verify `vm-check` and LF line-ending check via Makefile / SSH**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make vm-check"`
Expected: `rsync` populates `~/vlsi_work/vlsi-1`, `check-lf` reports `0` CRLF files, and `IIC-OSIC-TOOLS` echoes `ENV_OK`.

- [ ] **Step 4: Commit**

```bash
git add .gitattributes .gitignore sim/env.mk sim/setup_vm.sh sim/Makefile
git commit -m "chore(env): add Linux VMware SSH + IIC-OSIC-TOOLS runner and setup script"
```

---

### Task 2: Layer 1 Bit-Slice Datapath Core RTL & Verification (`loopback_core_4bit`)

**Files:**
- Create: `rtl/bitslice_1bit.v`
- Create: `rtl/piso_core_4bit.v`
- Create: `rtl/sipo_core_4bit.v`
- Create: `rtl/loopback_core_4bit.v`
- Test: `tb/sv/tb_core_sv.sv`

**Interfaces:**
- Consumes: `sim/Makefile` targets `lint` and `sim-core`.
- Produces (exact module & port signatures required by Plan 2, Plan 3, and Plan 4):
  - `module bitslice_1bit (input wire clk, input wire rst_n, input wire sel_i, input wire in0_i, input wire in1_i, output reg q_o);`
  - `module piso_core_4bit (input wire clk, input wire rst_n, input wire load_i, input wire [3:0] p_data_i, output wire s_data_o);`
  - `module sipo_core_4bit (input wire clk, input wire rst_n, input wire shift_en_i, input wire s_data_i, output wire [3:0] p_data_o);`
  - `module loopback_core_4bit (input wire clk, input wire rst_n, input wire load_i, input wire shift_en_i, input wire [3:0] p_data_i, output wire s_data_o, output wire [3:0] p_data_o);`

- [ ] **Step 1: Write the failing self-checking testbench `tb/sv/tb_core_sv.sv`**

Instantiate `bitslice_1bit`, `piso_core_4bit`, `sipo_core_4bit`, and `loopback_core_4bit` at `100 MHz` (`10 ns` period), dumping `core_sv.vcd`. Assert with `fail_count` + `$fatal(1, ...)` on:
1. Async mid-cycle reset (`#3 rst_n = 1'b0`): before the next `posedge clk`, `s_data_o === 1'b0` and `p_data_o === 4'b0000`.
2. Exhaustive 16-value loopback (`4'h0`..`4'hF`): pulse `load_i = 1` for 1 cycle, then 4 cycles of `shift_en_i = 1` (`load_i = 0`); verify each serial bit `s_data_o == word[k]` (`k=0..3`), verify `p_data_o == word` after the 4th shift edge, and verify `s_data_o == 1'b0` once idle.
3. Back-to-back streaming (`4'hB -> 4'h5 -> 4'hA -> 4'hF`) with zero idle cycles between 4-cycle frames.
4. `sipo_core_4bit` hold test: inject `shift_en_i = 0` for 1..3 cycles between valid serial bits while toggling `s_data_i` to inverted noise; assert `p_data_o` holds steady when `shift_en_i == 0` and reconstructs the exact 4-bit word after the 4th `shift_en_i == 1` edge.

- [ ] **Step 2: Run `sim-core` on the VM to verify compilation fails before RTL exists**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make sim-core"`
Expected: FAIL (`rtl/bitslice_1bit.v: No such file or directory` / unresolved modules).

- [ ] **Step 3: Implement `bitslice_1bit.v`, `piso_core_4bit.v`, `sipo_core_4bit.v`, and `loopback_core_4bit.v`**

Follow Spec Section 2.1–2.4 in strict Verilog-2001 (`default_nettype none` at top, `default_nettype wire` at bottom):
- `bitslice_1bit`: `wire d_w = sel_i ? in1_i : in0_i;` with `always @(posedge clk or negedge rst_n)` resetting `q_o <= 1'b0`.
- `piso_core_4bit`: structural instantiation of 4 `bitslice_1bit` (`u_slice_0`..`u_slice_3`), `in0_i` chained `{1'b0, q[3], q[2], q[1]}`, `s_data_o = q[0]`.
- `sipo_core_4bit`: structural instantiation of 4 `bitslice_1bit` (`u_slice_0`..`u_slice_3`), `in0_i = q[i]`, `in1_i` chained `{s_data_i, q[3], q[2], q[1]}`, `p_data_o = q`.
- `loopback_core_4bit`: structural instantiation connecting `u_piso_core.s_data_o` to `u_sipo_core.s_data_i`.

- [ ] **Step 4: Run Verilator lint and Icarus simulation `sim-core` to verify PASS**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make lint-core sim-core"`
Expected:
- `verilator --lint-only -Wall --top-module loopback_core_4bit rtl/bitslice_1bit.v rtl/piso_core_4bit.v rtl/sipo_core_4bit.v rtl/loopback_core_4bit.v` exits `0` with zero warnings.
- `iverilog -g2012` + `vvp` prints `CORE_TB SUMMARY: FAIL=0 PASS` and generates `core_sv.vcd`.

- [ ] **Step 5: Commit**

```bash
git add rtl/bitslice_1bit.v rtl/piso_core_4bit.v rtl/sipo_core_4bit.v rtl/loopback_core_4bit.v tb/sv/tb_core_sv.sv sim/Makefile
git commit -m "feat(rtl): add 4-bit bit-slice PISO/SIPO core modules and testbench"
```

---

### Task 3: Layer 2 Handshake System RTL, Portable Protocol Checker & 5-Suite Testbench (`converter_top`)

**Files:**
- Create: `rtl/piso_4bit.v`
- Create: `rtl/sipo_4bit.v`
- Create: `rtl/converter_top.v`
- Create: `tb/common/converter_checker.sv`
- Test: `tb/sv/tb_converter_sv.sv`
- Modify: `sim/Makefile`

**Interfaces:**
- Consumes: `sim/Makefile` runner.
- Produces:
  - `module piso_4bit #(parameter DATA_WIDTH = 4, parameter LSB_FIRST = 1) (input wire clk, input wire rst_n, input wire p_valid_i, input wire [DATA_WIDTH-1:0] p_data_i, output wire p_ready_o, output wire s_valid_o, output wire s_data_o, output wire done_o);`
  - `module sipo_4bit #(parameter DATA_WIDTH = 4, parameter LSB_FIRST = 1) (input wire clk, input wire rst_n, input wire s_valid_i, input wire s_data_i, output wire p_valid_o, output wire [DATA_WIDTH-1:0] p_data_o);`
  - `module converter_top #(parameter DATA_WIDTH = 4, parameter LSB_FIRST = 1) (input wire clk, input wire rst_n, input wire loopback_en_i, input wire tx_p_valid_i, input wire [DATA_WIDTH-1:0] tx_p_data_i, output wire tx_p_ready_o, output wire tx_s_valid_o, output wire tx_s_data_o, output wire tx_done_o, input wire rx_s_valid_i, input wire rx_s_data_i, output wire rx_p_valid_o, output wire [DATA_WIDTH-1:0] rx_p_data_o);`
  - `module converter_checker #(parameter int DATA_WIDTH = 4) (...all converter_top ports...)`

- [ ] **Step 1: Write `tb/common/converter_checker.sv` and failing 5-suite testbench `tb/sv/tb_converter_sv.sv`**

In `tb/common/converter_checker.sv`: implement all 6 cycle-accurate checks from Spec Section 4.2 using `iverilog -g2012`-compatible state tracking on `@(posedge clk)` and `#1step`/NBA-safe sampling (TX handshake stability, reset outputs, `DATA_WIDTH`-cycle PISO frame & `done_o` alignment, `tx_done_o -> tx_s_valid_o`, single-cycle `rx_p_valid_o` & `rx_p_data_o` stability, no `X`/`Z` on valid data/controls). Call `$fatal(1, ...)` on any violation.

In `tb/sv/tb_converter_sv.sv`: instantiate TWO `converter_top` + `converter_checker` pairs (`u_dut_lsb` with `LSB_FIRST=1`, `u_dut_msb` with `LSB_FIRST=0`) and run all 5 suites on both:
1. Suite 1: Exhaustive 16 values (`4'h0`..`4'hF`) in loopback (`loopback_en_i = 1`), checking serial bit order and `rx_p_data_o` latency (exact 5 cycles from TX handshake edge to `rx_p_valid_o` high).
2. Suite 2: 20-word 0-bubble back-to-back burst (`tx_p_valid_i` held `1` continuously across 80 cycles; assert `tx_s_valid_o` stays `1` for 80 consecutive cycles and all 20 words arrive in order).
3. Suite 3: Independent full-duplex mode (`loopback_en_i = 0`) driving distinct simultaneous TX parallel words and RX serial streams.
4. Suite 4: SIPO serial idle-gap resilience (`rx_s_valid_i = 0` random 1..4 cycle gaps between bits while `rx_s_data_i` toggles randomly).
5. Suite 5: Mid-stream async reset (`rst_n = 0` after bit 2 of an active loopback frame), followed on the very first clock after reset deassertion by a new 10-word sequence — proving zero frame-counter misalignment.

- [ ] **Step 2: Run `sim-top` on the VM to confirm failure before RTL exists**

Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make sim-top"`
Expected: FAIL (`rtl/converter_top.v` missing).

- [ ] **Step 3: Implement `rtl/piso_4bit.v`, `rtl/sipo_4bit.v`, and `rtl/converter_top.v`**

Follow Spec Section 3.1–3.3 strictly:
- Use internal `function integer clog2; input integer value; ... endfunction` with `localparam CNT_W = clog2(DATA_WIDTH);` and sized `localparam [CNT_W-1:0] LAST_BIT = DATA_WIDTH[CNT_W-1:0] - 1'b1;` and `ONE = {{(CNT_W-1){1'b0}}, 1'b1};` so `verilator -Wall` emits zero `WIDTH` warnings for any `DATA_WIDTH >= 2`.
- `piso_4bit`: single `shift_reg_q[DATA_WIDTH-1:0]`, `p_ready_o = ~active_q || (bit_cnt_q == LAST_BIT)`, `done_o = active_q && (bit_cnt_q == LAST_BIT)`.
- `sipo_4bit`: `(DATA_WIDTH-1)`-bit `shift_reg_q[DATA_WIDTH-2:0]`, `next_word = (LSB_FIRST != 0) ? {s_data_i, shift_reg_q} : {shift_reg_q, s_data_i}`, registered `p_data_q` and 1-cycle `p_valid_q`.
- `converter_top`: instantiates `u_piso` and `u_sipo` with loopback mux on `u_sipo` serial inputs.

- [ ] **Step 4: Run Verilator multi-parameter lint and full simulation (`make lint sim-all fetch-waves`)**

Add `lint` checks in `sim/Makefile` covering `(DATA_WIDTH=4, LSB_FIRST=1)`, `(DATA_WIDTH=4, LSB_FIRST=0)`, and `(DATA_WIDTH=8, LSB_FIRST=1)`, then execute:
Run: `ssh <VM_SSH_HOST> "cd /mnt/hgfs/vlsi-1/sim && make lint sim-all fetch-waves"`
Expected:
- All 4 `verilator --lint-only -Wall` invocations (`loopback_core_4bit` + 3 `converter_top` parameter sets) exit `0` with `0` warnings.
- `tb_core_sv` and `tb_converter_sv` print `FAIL=0` (`PASS`) for both `LSB_FIRST=1` and `LSB_FIRST=0`.
- `core_sv.vcd` and `converter_sv.vcd` are copied back to `/mnt/hgfs/vlsi-1/sim/waves/` for inspection in GTKWave.

- [ ] **Step 5: Commit**

```bash
git add rtl/piso_4bit.v rtl/sipo_4bit.v rtl/converter_top.v tb/common/converter_checker.sv tb/sv/tb_converter_sv.sv sim/Makefile
git commit -m "feat(rtl): implement parameterized 4-bit PISO/SIPO converter_top and 5-suite SV verification"
```
