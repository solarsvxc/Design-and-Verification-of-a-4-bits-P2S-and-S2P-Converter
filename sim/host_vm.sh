#!/usr/bin/env bash
# Host-side entry point (Windows Git Bash / WSL / macOS / Linux) to sync the
# repository cleanly to the Linux VM workdir and invoke make targets inside sim/.
set -euo pipefail

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname "$0")" && pwd -P)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd -P)

parse_env_mk() {
  sed -n "s/^$1[[:space:]]*?=[[:space:]]*//p" "$SCRIPT_DIR/env.mk" | head -n 1 | tr -d '\r'
}

VM_SSH_HOST="${VM_SSH_HOST:-$(parse_env_mk VM_SSH_HOST)}"
VM_WORK_DIR="${VM_WORK_DIR:-$(parse_env_mk VM_WORK_DIR)}"

if [ $# -eq 0 ]; then
  set -- vm-check
fi

# Clean managed source directories on VM (preserving work/, runs/, and results/ caches)
ssh -n -o BatchMode=yes "$VM_SSH_HOST" "
  set -euo pipefail
  mkdir -p '$VM_WORK_DIR'
  rm -rf '$VM_WORK_DIR/rtl' '$VM_WORK_DIR/tb' '$VM_WORK_DIR/sim' '$VM_WORK_DIR/docs'
  rm -rf '$VM_WORK_DIR/asic/semi_custom/scripts' '$VM_WORK_DIR/asic/semi_custom/spice' \
         '$VM_WORK_DIR/asic/semi_custom/loopback_core_4bit' '$VM_WORK_DIR/asic/semi_custom/converter_top'
  rm -rf '$VM_WORK_DIR/asic/full_custom/scripts' '$VM_WORK_DIR/asic/full_custom/xschem' \
         '$VM_WORK_DIR/asic/full_custom/magic' '$VM_WORK_DIR/asic/full_custom/lvs' '$VM_WORK_DIR/asic/full_custom/spice'
  find '$VM_WORK_DIR/benchmark' -maxdepth 1 -type f -delete 2>/dev/null || true
"

# Stream current workspace files to VM
tar -C "$REPO_ROOT" \
  --exclude='./.git' \
  --exclude='./.superpowers' \
  --exclude='./.licenses' \
  --exclude='./sim/waves' \
  --exclude='./work' \
  --exclude='./asic/semi_custom/runs' \
  --exclude='./asic/semi_custom/*/runs' \
  --exclude='./asic/full_custom/runs' \
  -cf - . | ssh -o BatchMode=yes "$VM_SSH_HOST" "tar -C '$VM_WORK_DIR' -xf -"

# Run requested make target(s) on VM
ssh -n -o BatchMode=yes "$VM_SSH_HOST" "make -C '$VM_WORK_DIR/sim' $*"
