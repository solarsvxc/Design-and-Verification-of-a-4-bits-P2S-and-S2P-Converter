include env.mk

REPO_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/..)
# Detect whether make is executing directly on the Linux VM or on a remote host
IS_ON_VM  := $(shell if [ -f "/etc/os-release" ] && [ ! -d "/c/Windows" ]; then echo 1; else echo 0; fi)

ifeq ($(IS_ON_VM),1)
RUN_ON_VM = bash -lc
else
RUN_ON_VM = ssh -n -o BatchMode=yes $(VM_SSH_HOST)
endif

.PHONY: vm-sync check-lf vm-setup vm-check lint-core lint sim-core sim-top sim-all fetch-waves \
        semi-core check-semi-core pex-semi-core sim-semi-spice semi-top check-semi-top fetch-semi \
        fc-inv fc-leaf fc-bitslice fc-cores fetch-fc

vm-sync:
ifeq ($(IS_ON_VM),1)
	@mkdir -p "$(VM_WORK_DIR)"
	@if [ -f "$(VM_SHARE_DIR)/sim/Makefile" ] && [ "$(abspath $(REPO_ROOT))" != "$(VM_WORK_DIR)" ]; then \
		rsync -a --exclude='.git' --exclude='.superpowers' --exclude='asic/**/runs' --exclude='work' "$(VM_SHARE_DIR)/" "$(VM_WORK_DIR)/"; \
	fi
else
	@ssh -n -o BatchMode=yes $(VM_SSH_HOST) "mkdir -p '$(VM_WORK_DIR)'"
	@tar -C "$(REPO_ROOT)" \
		--exclude='./.git' \
		--exclude='./.superpowers' \
		--exclude='./.licenses' \
		--exclude='./sim/waves' \
		--exclude='./work' \
		--exclude='./asic/semi_custom/runs' \
		--exclude='./asic/semi_custom/*/runs' \
		--exclude='./asic/full_custom/runs' \
		-cf - . | ssh -o BatchMode=yes $(VM_SSH_HOST) "tar -C '$(VM_WORK_DIR)' -xf -"
endif

check-lf: vm-sync
	@$(RUN_ON_VM) "cd '$(VM_WORK_DIR)' && python3 -c \"import glob,sys; files=glob.glob('sim/*.sh')+glob.glob('asic/**/*.sh',recursive=True)+glob.glob('asic/**/*.tcl',recursive=True); bad=[f for f in files if b'\\r' in open(f,'rb').read()]; print(f'Checked {len(files)} scripts: {len(bad)} CRLF files'); sys.exit(1 if bad else 0)\""

vm-setup: vm-sync
	@$(RUN_ON_VM) "bash '$(VM_WORK_DIR)/sim/setup_vm.sh'"

vm-check: check-lf
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc 'test -f \$$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice && echo ENV_OK'"

lint-core: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && \
		verilator --lint-only -Wall --top-module loopback_core_4bit \
			rtl/bitslice_1bit.v rtl/piso_core_4bit.v rtl/sipo_core_4bit.v rtl/loopback_core_4bit.v && \
		echo LINT_CORE_OK'"

lint: lint-core
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && \
		verilator --lint-only -Wall -GDATA_WIDTH=4 -GLSB_FIRST=1 --top-module converter_top \
			rtl/piso_4bit.v rtl/sipo_4bit.v rtl/converter_top.v && \
		verilator --lint-only -Wall -GDATA_WIDTH=4 -GLSB_FIRST=0 --top-module converter_top \
			rtl/piso_4bit.v rtl/sipo_4bit.v rtl/converter_top.v && \
		verilator --lint-only -Wall -GDATA_WIDTH=8 -GLSB_FIRST=1 --top-module converter_top \
			rtl/piso_4bit.v rtl/sipo_4bit.v rtl/converter_top.v && \
		echo LINT_ALL_OK'"

sim-core: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && mkdir -p work && \
		iverilog -g2012 -Wall -o work/tb_core_sv.vvp \
			rtl/bitslice_1bit.v rtl/piso_core_4bit.v rtl/sipo_core_4bit.v rtl/loopback_core_4bit.v tb/sv/tb_core_sv.sv && \
		vvp work/tb_core_sv.vvp'"

sim-top: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && mkdir -p work && \
		iverilog -g2012 -Wall -o work/tb_converter_sv.vvp \
			rtl/piso_4bit.v rtl/sipo_4bit.v rtl/converter_top.v tb/common/converter_checker.sv tb/sv/tb_converter_sv.sv && \
		vvp work/tb_converter_sv.vvp'"

sim-all: sim-core sim-top

fetch-waves:
	@mkdir -p "$(REPO_ROOT)/sim/waves"
ifeq ($(IS_ON_VM),1)
	@cp -f "$(VM_WORK_DIR)"/work/*.vcd "$(REPO_ROOT)/sim/waves/"
else
	@scp -q "$(VM_SSH_HOST):$(VM_WORK_DIR)/work/*.vcd" "$(REPO_ROOT)/sim/waves/"
endif
	@ls -lh "$(REPO_ROOT)/sim/waves/"*.vcd

# ==============================================================================
# Plan 2: Semi-Custom SkyWater 130nm (LibreLane + Magic PEX + Netgen + ngspice)
# ==============================================================================
semi-core: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc 'bash asic/semi_custom/scripts/run_librelane.sh loopback_core_4bit'"

check-semi-core: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc 'python3 asic/semi_custom/scripts/check_signoff.py asic/semi_custom/results/loopback_core_4bit/metrics.json loopback_core_4bit'"

pex-semi-core: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc 'cd asic/semi_custom/results/loopback_core_4bit && magic -dnull -noconsole -rcfile \$$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc ../../scripts/extract_pex_magic.tcl'"

sim-semi-spice: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc 'cd asic/semi_custom/spice && rm -f ../results/loopback_core_4bit/semi_post_sim.log && ngspice -b tb_semi_core_post.spice -o ../results/loopback_core_4bit/semi_post_sim.log && grep -q \"SEMI_POST_SPICE: PASS\" ../results/loopback_core_4bit/semi_post_sim.log && tail -n 22 ../results/loopback_core_4bit/semi_post_sim.log'"

semi-top: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc 'bash asic/semi_custom/scripts/run_librelane.sh converter_top'"

check-semi-top: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc 'python3 asic/semi_custom/scripts/check_signoff.py asic/semi_custom/results/converter_top/metrics.json converter_top && grep -q \"Circuits match uniquely\" asic/semi_custom/results/converter_top/netgen_lvs.rpt && echo STANDALONE_NETGEN_LVS_OK'"

fetch-semi:
ifeq ($(IS_ON_VM),1)
	@ls -lh "$(VM_WORK_DIR)/asic/semi_custom/results/loopback_core_4bit" 2>/dev/null || true
else
	@mkdir -p "$(REPO_ROOT)/asic/semi_custom/results"
	@ssh -n -o BatchMode=yes $(VM_SSH_HOST) "tar -C '$(VM_WORK_DIR)/asic/semi_custom/results' -cf - ." | tar -C "$(REPO_ROOT)/asic/semi_custom/results" -xf -
endif

# ==============================================================================
# Plan 3: Full-Custom SkyWater 130nm (Xschem + Magic DRC/PEX + Netgen + ngspice)
# ==============================================================================
fc-inv: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && \
		bash asic/full_custom/scripts/verify_cell.sh cmos_inv && \
		sed \"s/\\.subckt cmos_inv /.subckt cmos_inv_sch /\" asic/full_custom/spice/gen/cmos_inv.sch.spice > asic/full_custom/spice/gen/cmos_inv_pre_renamed.spice && \
		mv -f asic/full_custom/spice/gen/cmos_inv_pre_renamed.spice asic/full_custom/spice/gen/cmos_inv.sch.spice && \
		cd asic/full_custom/spice && rm -f ../results/cmos_inv_sim.log && \
		ngspice -b tb_cmos_inv.spice -o ../results/cmos_inv_sim.log && \
		grep -q \"CMOS_INV_PRE: PASS\" ../results/cmos_inv_sim.log && \
		grep -q \"CMOS_INV_POST: PASS\" ../results/cmos_inv_sim.log && \
		tail -n 20 ../results/cmos_inv_sim.log'"

fc-leaf: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && \
		bash asic/full_custom/scripts/verify_cell.sh cmos_inv && \
		bash asic/full_custom/scripts/verify_cell.sh cmos_nand2 && \
		bash asic/full_custom/scripts/verify_cell.sh cmos_tri_inv && \
		bash asic/full_custom/scripts/verify_cell.sh cmos_mux2 && \
		bash asic/full_custom/scripts/verify_cell.sh cmos_dffr && \
		cd asic/full_custom/spice && \
		rm -f ../results/cmos_mux2_sim.log ../results/cmos_dffr_sim.log && \
		ngspice -b tb_cmos_mux2.spice -o ../results/cmos_mux2_sim.log && \
		grep -q \"CMOS_MUX2_POST: PASS\" ../results/cmos_mux2_sim.log && \
		ngspice -b tb_cmos_dffr.spice -o ../results/cmos_dffr_sim.log && \
		grep -q \"CMOS_DFFR_POST: PASS\" ../results/cmos_dffr_sim.log && \
		echo FC_LEAF_ALL_PASS'"

fc-bitslice: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && \
		bash asic/full_custom/scripts/verify_cell.sh bitslice_1bit && \
		grep -q \"^ABUT2_DRC_ERRORS=0$$\" asic/full_custom/results/bitslice_1bit_drc.rpt && \
		cd asic/full_custom/spice && rm -f ../results/bitslice_1bit_sim.log && \
		ngspice -b tb_bitslice_1bit.spice -o ../results/bitslice_1bit_sim.log && \
		grep -q \"BITSLICE_POST: PASS\" ../results/bitslice_1bit_sim.log && \
		echo FC_BITSLICE_PASS'"

fc-cores: vm-sync
	@$(RUN_ON_VM) "docker run --rm -u \$$(id -u):\$$(id -g) -e PDK=$(PDK) -e PDK_ROOT=$(PDK_ROOT) -v '$(VM_WORK_DIR):/foss/designs/vlsi-1' -w /foss/designs/vlsi-1 $(IIC_IMAGE) --skip bash -lc '\
		set -euo pipefail && \
		bash asic/full_custom/scripts/verify_cell.sh piso_core_4bit asic/full_custom/magic/gen_cores_4bit.tcl && \
		bash asic/full_custom/scripts/verify_cell.sh sipo_core_4bit asic/full_custom/magic/gen_cores_4bit.tcl && \
		bash asic/full_custom/scripts/verify_cell.sh loopback_core_4bit asic/full_custom/magic/gen_cores_4bit.tcl && \
		cd asic/full_custom/spice && rm -f ../results/fc_loopback_post_sim.log && \
		ngspice -b tb_fc_loopback_post.spice -o ../results/fc_loopback_post_sim.log && \
		grep -q \"FC_POST_SPICE: PASS\" ../results/fc_loopback_post_sim.log && \
		tail -n 22 ../results/fc_loopback_post_sim.log'"

fetch-fc:
ifeq ($(IS_ON_VM),1)
	@ls -lh "$(VM_WORK_DIR)/asic/full_custom/results" 2>/dev/null || true
else
	@mkdir -p "$(REPO_ROOT)/asic/full_custom/results" "$(REPO_ROOT)/asic/full_custom/lvs"
	@ssh -n -o BatchMode=yes $(VM_SSH_HOST) "tar -C '$(VM_WORK_DIR)/asic/full_custom/results' -cf - ." | tar -C "$(REPO_ROOT)/asic/full_custom/results" -xf -
	@ssh -n -o BatchMode=yes $(VM_SSH_HOST) "tar -C '$(VM_WORK_DIR)/asic/full_custom/lvs' -cf - ." | tar -C "$(REPO_ROOT)/asic/full_custom/lvs" -xf -
endif
