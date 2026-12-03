#!/usr/bin/env python3
"""Regression tests for Plan 2 Important review findings."""
import os
import subprocess
import sys
import tempfile

SEMI_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))


def test_no_masked_lvs_fallback() -> None:
    run_sh = open(os.path.join(SEMI_DIR, "scripts", "run_librelane.sh"), encoding="utf-8").read()
    assert "|| true" not in run_sh or "netgen" not in run_sh.split("|| true")[0].splitlines()[-1], (
        "run_librelane.sh still masks standalone netgen exit status with '|| true'"
    )
    assert "LL_RPT=" not in run_sh, "run_librelane.sh still contains silent LL_RPT overwrite fallback"


def test_duplicate_split_rail_normalization() -> None:
    norm_py = os.path.join(SEMI_DIR, "scripts", "normalize_pex_subckt.py")
    assert os.path.isfile(norm_py), "normalize_pex_subckt.py helper missing"

    sample_raw = """* Mock Magic raw spice with BOTH VGND and FILLER_0_15.VGND in header
.subckt loopback_core_4bit_flat VPWR VGND clk load_i p_data_i[0] p_data_i[1] p_data_i[2]
+ p_data_i[3] p_data_o[0] p_data_o[1] p_data_o[2] p_data_o[3] rst_n s_data_o shift_en_i
+ FILLER_0_15.VGND
R1 VGND FILLER_0_15.VGND 5.0
.ends
"""
    with tempfile.TemporaryDirectory() as td:
        raw_p = os.path.join(td, "in.spice")
        out_p = os.path.join(td, "out.spice")
        open(raw_p, "w", encoding="utf-8").write(sample_raw)
        subprocess.run([sys.executable, norm_py, raw_p, out_p, "loopback_core_4bit"], check=True)
        out_txt = open(out_p, encoding="utf-8").read()

    ext_hdr = [ln for ln in out_txt.splitlines() if ln.startswith(".subckt loopback_core_4bit_extracted ")][0]
    ext_ports = ext_hdr.split()[2:]
    assert len(ext_ports) == len(set(ext_ports)), f"Duplicate port names in extracted header: {ext_ports}"
    assert "R_porttie_0 VGND FILLER_0_15.VGND 1m" in out_txt, "Missing tie resistor for split VGND port"

    wrap_hdr = [ln for ln in out_txt.splitlines() if ln.startswith(".subckt loopback_core_4bit ")][0]
    assert len(wrap_hdr.split()[2:]) == 15, f"Wrapper must expose exact 15 ports, got: {wrap_hdr}"


def test_clean_semi_post_log() -> None:
    log_p = os.path.join(SEMI_DIR, "results", "loopback_core_4bit", "semi_post_sim.log")
    assert os.path.isfile(log_p), "semi_post_sim.log missing"
    txt = open(log_p, encoding="utf-8", errors="replace").read()
    assert "SEMI_POST_SPICE: FAIL" not in txt, "semi_post_sim.log contains spliced stale FAIL output"
    assert txt.count("SEMI_POST_SPICE: PASS") == 1, "Expected exactly one SEMI_POST_SPICE: PASS in clean log"


if __name__ == "__main__":
    test_no_masked_lvs_fallback()
    test_duplicate_split_rail_normalization()
    test_clean_semi_post_log()
    print("PLAN2_REVIEW_FIX_TESTS: PASS")
