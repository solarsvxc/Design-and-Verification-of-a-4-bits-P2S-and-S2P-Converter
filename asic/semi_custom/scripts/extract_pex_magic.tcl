# Magic batch script: extract flat transistor + parasitic RC netlist from GDSII
gds read loopback_core_4bit.gds
load loopback_core_4bit
select top cell

# Flatten standard cells to Sky130 primitive MOSFETs while keeping top-level ports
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

# Normalize top subcircuit pin order via name-matched wrapper and tie split rail ports
set fp [open "loopback_core_4bit.raw.spice" r]
set raw_text [read $fp]
close $fp

set lines [split $raw_text "\n"]
set out_lines {}
set raw_ports {}
set in_hdr 0

foreach line $lines {
    if {[regexp {^\.subckt\s+loopback_core_4bit_flat\s+(.*)$} $line -> rest]} {
        lappend out_lines ".subckt loopback_core_4bit_extracted $rest"
        foreach tok [split [string trim $rest]] {
            if {$tok ne ""} { lappend raw_ports $tok }
        }
        set in_hdr 1
    } elseif {$in_hdr && [regexp {^\+\s*(.*)$} $line -> cont]} {
        lappend out_lines $line
        foreach tok [split [string trim $cont]] {
            if {$tok ne ""} { lappend raw_ports $tok }
        }
    } else {
        set in_hdr 0
        lappend out_lines $line
    }
}

set req_ports {clk rst_n load_i shift_en_i p_data_i[3] p_data_i[2] p_data_i[1] p_data_i[0] s_data_o p_data_o[3] p_data_o[2] p_data_o[1] p_data_o[0] VPWR VGND}
puts "Extracted raw ports ([llength $raw_ports]): $raw_ports"

set extra_ties {}
set fixed_hdr_ports {}
set seen_std {}
foreach rp $raw_ports {
    if {[lsearch -exact $req_ports $rp] >= 0} {
        lappend fixed_hdr_ports $rp
        lappend seen_std $rp
    } else {
        set matched ""
        foreach stdp $req_ports {
            if {[string match "*.$stdp" $rp] || [string match "*/$stdp" $rp]} {
                set matched $stdp
                break
            }
        }
        if {$matched eq ""} {
            puts stderr "ERROR: Unrecognized extracted port '$rp'!"
            exit 1
        }
        lappend fixed_hdr_ports $matched
        lappend seen_std $matched
        lappend extra_ties "R_porttie_[llength $extra_ties] $matched $rp 1m"
    }
}

foreach p $req_ports {
    if {[lsearch -exact $seen_std $p] < 0} {
        puts stderr "ERROR: Missing expected port '$p' in extracted netlist!"
        exit 1
    }
}

set final_lines {}
set hdr_done 0
foreach line $out_lines {
    if {!$hdr_done && [string match ".subckt loopback_core_4bit_extracted *" $line]} {
        lappend final_lines ".subckt loopback_core_4bit_extracted [join $fixed_hdr_ports { }]"
        foreach tie $extra_ties {
            lappend final_lines $tie
        }
        set hdr_done 1
    } elseif {$hdr_done == 1 && [string match "+*" $line]} {
        # Skip old continuation lines of replaced header
    } else {
        if {$hdr_done == 1} { set hdr_done 2 }
        lappend final_lines $line
    }
}

lappend final_lines ""
lappend final_lines "* Standardized 15-pin wrapper for post-layout simulation & PPA benchmarking"
lappend final_lines ".subckt loopback_core_4bit [join $req_ports { }]"
lappend final_lines "Xext [join $fixed_hdr_ports { }] loopback_core_4bit_extracted"
lappend final_lines ".ends"
lappend final_lines ""

set out_fp [open "loopback_core_4bit.pex.spice" w]
puts $out_fp [join $final_lines "\n"]
close $out_fp

file delete -force loopback_core_4bit.raw.spice
puts "PEX_EXTRACT_OK"
quit -noprompt
