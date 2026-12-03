#!/usr/bin/env python3
"""Normalize Magic flattened PEX .subckt header to deterministic 15-pin order without duplicate ports."""
import re
import sys

REQ_PORTS = [
    "clk", "rst_n", "load_i", "shift_en_i",
    "p_data_i[3]", "p_data_i[2]", "p_data_i[1]", "p_data_i[0]",
    "s_data_o",
    "p_data_o[3]", "p_data_o[2]", "p_data_o[1]", "p_data_o[0]",
    "VPWR", "VGND",
]


def main() -> int:
    if len(sys.argv) < 4:
        print("usage: normalize_pex_subckt.py <raw.spice> <out.pex.spice> <design_name>", file=sys.stderr)
        return 2

    raw_path, out_path, design = sys.argv[1], sys.argv[2], sys.argv[3]
    lines = open(raw_path, "r", encoding="utf-8").read().splitlines()

    raw_ports: list[str] = []
    body_lines: list[str] = []
    in_hdr = False
    hdr_found = False

    subckt_re = re.compile(rf"^\.subckt\s+{re.escape(design)}(?:_flat)?\s+(.*)$")

    for line in lines:
        m = subckt_re.match(line)
        if not hdr_found and m:
            raw_ports.extend(m.group(1).split())
            in_hdr = True
            hdr_found = True
            body_lines.append("__EXTRACTED_HEADER_PLACEHOLDER__")
        elif in_hdr and line.startswith("+"):
            raw_ports.extend(line[1:].split())
        else:
            in_hdr = False
            body_lines.append(line)

    if not hdr_found:
        print(f"ERROR: .subckt {design}_flat not found in {raw_path}", file=sys.stderr)
        return 1

    dedup_hdr_ports: list[str] = []
    extra_ties: list[str] = []

    for rp in raw_ports:
        if rp in REQ_PORTS:
            canon = rp
        else:
            canon = ""
            for stdp in REQ_PORTS:
                if rp.endswith("." + stdp) or rp.endswith("/" + stdp):
                    canon = stdp
                    break
            if not canon:
                print(f"ERROR: Unrecognized extracted port '{rp}'", file=sys.stderr)
                return 1
            extra_ties.append(f"R_porttie_{len(extra_ties)} {canon} {rp} 1m")

        if canon not in dedup_hdr_ports:
            dedup_hdr_ports.append(canon)

    missing = [p for p in REQ_PORTS if p not in dedup_hdr_ports]
    if missing:
        print(f"ERROR: Missing expected ports in {raw_path}: {missing}", file=sys.stderr)
        return 1

    final_lines: list[str] = []
    for line in body_lines:
        if line == "__EXTRACTED_HEADER_PLACEHOLDER__":
            final_lines.append(f".subckt {design}_extracted {' '.join(dedup_hdr_ports)}")
            final_lines.extend(extra_ties)
        else:
            final_lines.append(line)

    final_lines.extend([
        "",
        "* Standardized 15-pin wrapper for post-layout simulation & PPA benchmarking",
        f".subckt {design} {' '.join(REQ_PORTS)}",
        f"Xext {' '.join(dedup_hdr_ports)} {design}_extracted",
        ".ends",
        "",
    ])

    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(final_lines))
    return 0


if __name__ == "__main__":
    sys.exit(main())
