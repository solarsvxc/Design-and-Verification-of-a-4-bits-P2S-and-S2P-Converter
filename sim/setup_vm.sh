#!/usr/bin/env bash
set -euo pipefail

VM_SHARE_DIR="${VM_SHARE_DIR:-/mnt/hgfs/vlsi-1}"
VM_WORK_DIR="${VM_WORK_DIR:-$HOME/vlsi_work/vlsi-1}"
IIC_IMAGE="${IIC_IMAGE:-hpretl/iic-osic-tools:latest}"
SUDO_PASS="${SUDO_PASS:-}"

run_sudo() {
  if sudo -n true 2>/dev/null; then
    sudo "$@"
  elif [ -n "$SUDO_PASS" ]; then
    printf '%s\n' "$SUDO_PASS" | sudo -S -p '' "$@"
  else
    sudo "$@"
  fi
}

echo "=== [1/4] Checking VMware Shared Folder & Work Directory ==="
if [ -d "$VM_SHARE_DIR" ] && [ -n "$(ls -A "$VM_SHARE_DIR" 2>/dev/null || true)" ]; then
  echo "Found mounted VMware Shared Folder at $VM_SHARE_DIR"
  ls -la "$VM_SHARE_DIR" | head -n 10
else
  echo "Note: $VM_SHARE_DIR is not mounted; SSH tar sync into $VM_WORK_DIR will be used."
fi
mkdir -p "$VM_WORK_DIR"

echo "=== [2/4] Ensuring Docker, rsync, and make are installed ==="
MISSING_PKGS=()
command -v docker >/dev/null 2>&1 || MISSING_PKGS+=("docker.io")
command -v rsync  >/dev/null 2>&1 || MISSING_PKGS+=("rsync")
command -v make   >/dev/null 2>&1 || MISSING_PKGS+=("make")

if [ "${#MISSING_PKGS[@]}" -gt 0 ]; then
  run_sudo apt-get update -qq
  run_sudo apt-get install -y "${MISSING_PKGS[@]}"
fi

if ! id -nG "$USER" | grep -qw docker; then
  echo "Adding $USER to docker group..."
  run_sudo usermod -aG docker "$USER"
fi

run_docker() {
  if docker info >/dev/null 2>&1; then
    docker "$@"
  else
    run_sudo docker "$@"
  fi
}

echo "=== [3/4] Pulling IIC-OSIC-TOOLS image ($IIC_IMAGE) ==="
run_docker pull "$IIC_IMAGE"

echo "=== [4/4] Verifying EDA Toolchain & SkyWater 130nm PDK inside container ==="
run_docker run --rm \
  -u "$(id -u):$(id -g)" \
  -e PDK=sky130A \
  -e PDK_ROOT=/foss/pdks \
  -v "$VM_WORK_DIR:/foss/designs/vlsi-1" \
  -w /foss/designs/vlsi-1 \
  "$IIC_IMAGE" --skip bash -lc '
    set -euo pipefail
    echo "--- Icarus Verilog ---"
    iverilog -V | head -n 1
    echo "--- Verilator ---"
    verilator --version
    echo "--- Yosys ---"
    yosys -V
    echo "--- Magic ---"
    magic --version
    echo "--- Netgen ---"
    netgen -batch quit | head -n 2 || true
    echo "--- ngspice ---"
    ngspice -v | head -n 2
    echo "--- Xschem ---"
    xschem -v | head -n 1
    SPICE_LIB="$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice"
    test -f "$SPICE_LIB"
    echo "Verified PDK library: $SPICE_LIB"
    echo "SETUP_VM_OK"
  '
