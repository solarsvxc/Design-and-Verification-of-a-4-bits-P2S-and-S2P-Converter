# Magic batch script: extract flat transistor + parasitic RC netlist from GDSII
gds read loopback_core_4bit.gds
load loopback_core_4bit
select top cell

flatten loopback_core_4bit_flat
load loopback_core_4bit_flat
select top cell

extract do local
extract all
ext2sim labels on
ext2sim
extresist tolerance 10
extresist
ext2spice lvs
ext2spice cthresh 0.01
ext2spice extresist on
ext2spice subcircuit top on
ext2spice -o loopback_core_4bit.raw.spice

exec python3 ../../scripts/normalize_pex_subckt.py loopback_core_4bit.raw.spice loopback_core_4bit.pex.spice loopback_core_4bit

foreach tmp [glob -nocomplain loopback_core_4bit.raw.spice *.ext *.sim *.nodes] {
    file delete -force $tmp
}
puts "PEX_EXTRACT_OK"
quit -noprompt
