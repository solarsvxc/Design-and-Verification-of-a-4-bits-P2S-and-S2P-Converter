#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "usage: run_librelane.sh <design_name>" >&2
  exit 2
fi

DESIGN="$1"
SEMI_DIR=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd -P)
DESIGN_DIR="$SEMI_DIR/$DESIGN"
OUT_DIR="$SEMI_DIR/results/$DESIGN"

if command -v librelane >/dev/null 2>&1; then
  FLOW_BIN="librelane"
elif command -v openlane >/dev/null 2>&1; then
  FLOW_BIN="openlane"
else
  echo "ERROR: neither librelane nor openlane found in PATH" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
cd "$DESIGN_DIR"

echo "=== Running $FLOW_BIN for $DESIGN ==="
"$FLOW_BIN" \
  --manual-pdk \
  --pdk-root "${PDK_ROOT:-/foss/pdks}" \
  -p "${PDK:-sky130A}" \
  --run-tag signoff \
  --overwrite \
  config.json

RUN_DIR="$DESIGN_DIR/runs/signoff"
FINAL_DIR="$RUN_DIR/final"

cp -f "$FINAL_DIR/gds/$DESIGN.gds" "$OUT_DIR/$DESIGN.gds"
cp -f "$FINAL_DIR/def/$DESIGN.def" "$OUT_DIR/$DESIGN.def"
cp -f "$FINAL_DIR/pnl/$DESIGN.pnl.v" "$OUT_DIR/$DESIGN.pnl.v"
cp -f "$FINAL_DIR/nl/$DESIGN.nl.v" "$OUT_DIR/$DESIGN.nl.v" 2>/dev/null || true
cp -f "$FINAL_DIR/metrics.json" "$OUT_DIR/metrics.json"

SPEF_NOM=$(find "$FINAL_DIR/spef" -path "*nom*" -name "*.spef" 2>/dev/null | head -n 1 || true)
if [ -z "$SPEF_NOM" ]; then
  SPEF_NOM=$(find "$FINAL_DIR/spef" -name "*.spef" 2>/dev/null | sort | head -n 1 || true)
fi
if [ -n "$SPEF_NOM" ]; then
  cp -f "$SPEF_NOM" "$OUT_DIR/$DESIGN.spef"
fi

if [ -f "$FINAL_DIR/spice/$DESIGN.spice" ]; then
  cp -f "$FINAL_DIR/spice/$DESIGN.spice" "$OUT_DIR/$DESIGN.lvs.spice"
else
  LVS_SPICE=$(find "$RUN_DIR" -name "$DESIGN.lef.spice" -o -name "$DESIGN.spice" 2>/dev/null | sort | head -n 1)
  cp -f "$LVS_SPICE" "$OUT_DIR/$DESIGN.lvs.spice"
fi

# Fail-closed standalone Netgen LVS verification against powered post-PnR Verilog netlist
SETUP_TCL="${PDK_ROOT:-/foss/pdks}/sky130A/libs.tech/netgen/sky130A_setup.tcl"
rm -f "$OUT_DIR/netgen_lvs.rpt"
netgen -batch lvs \
  "$OUT_DIR/$DESIGN.lvs.spice $DESIGN" \
  "$OUT_DIR/$DESIGN.pnl.v $DESIGN" \
  "$SETUP_TCL" \
  "$OUT_DIR/netgen_lvs.rpt" \
  -blackbox

grep -q "Circuits match uniquely" "$OUT_DIR/netgen_lvs.rpt"

echo "=== Saved Semi-Custom artifacts to $OUT_DIR ==="
ls -lh "$OUT_DIR"
