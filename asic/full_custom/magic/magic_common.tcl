# Shared SkyWater 130nm Full-Custom layout primitives (4.00 um standard rail pitch)
# Coordinates are specified in microns (um) for clarity and DRC determinism.

proc box_um {x1 y1 x2 y2} {
    box values ${x1}um ${y1}um ${x2}um ${y2}um
}

proc paint_rect {layer x1 y1 x2 y2} {
    box_um $x1 $y1 $x2 $y2
    paint $layer
}

# Paint standard 4.00 um tall power/ground met1 rails, continuous nwell, and left-edge taps
proc draw_cell_frame {w_um} {
    # Continuous N-well across top half (y = 1.90 .. 4.44 um, extending 0.20 um past x edges for abutment)
    paint_rect nwell -0.20 1.90 [expr {$w_um + 0.20}] 4.44

    # VGND met1 rail centered at y = 0.00 um (-0.24 .. +0.24 um)
    paint_rect met1 0.00 -0.24 $w_um 0.24

    # VPWR met1 rail centered at y = 4.00 um (3.76 .. 4.24 um)
    paint_rect met1 0.00 3.76 $w_um 4.24

    # Substrate p+ tap under VGND rail (x = 0.20 .. 0.56 um)
    paint_rect psubdiff 0.20 -0.22 0.56 0.22
    paint_rect psc      0.295 -0.085 0.465 0.085
    paint_rect li1      0.24  -0.18  0.52  0.18
    paint_rect viali    0.295 -0.085 0.465 0.085

    # N-well n+ tap under VPWR rail (x = 0.20 .. 0.56 um)
    paint_rect nsubdiff 0.20 3.78 0.56 4.22
    paint_rect nsc      0.295 3.915 0.465 4.085
    paint_rect li1      0.24  3.82  0.52  4.18
    paint_rect viali    0.295 3.915 0.465 4.085
}

# Draw a vertical complementary PMOS (Wp=1.00um, y=2.25..3.25) + NMOS (Wn=0.50um, y=0.75..1.25)
# finger chain with N_fingers gates starting at x0 with gate-to-gate pitch 0.56 um (shared S/D).
proc draw_cmos_chain {x0 n_fingers {draw_pmos 1} {draw_nmos 1}} {
    set pitch 0.56
    set x_first_sd [expr {$x0}]
    set x_last_sd  [expr {$x0 + $n_fingers * $pitch}]
    set diff_x1    [expr {$x_first_sd - 0.17}]
    set diff_x2    [expr {$x_last_sd  + 0.17}]

    if {$draw_pmos} {
        paint_rect pdiff $diff_x1 2.25 $diff_x2 3.25
    }
    if {$draw_nmos} {
        paint_rect ndiff $diff_x1 0.75 $diff_x2 1.25
    }

    # Paint gates (L = 0.15 um)
    for {set i 0} {$i < $n_fingers} {incr i} {
        set xg [expr {$x0 + ($i + 0.5) * $pitch}]
        set gx1 [expr {$xg - 0.075}]
        set gx2 [expr {$xg + 0.075}]
        if {$draw_pmos && $draw_nmos} {
            paint_rect poly $gx1 0.53 $gx2 3.47
        } elseif {$draw_pmos} {
            paint_rect poly $gx1 2.03 $gx2 3.47
        } elseif {$draw_nmos} {
            paint_rect poly $gx1 0.53 $gx2 1.47
        }
    }

    # Paint exact 0.17x0.17 um S/D diffusion contacts with >= 0.09 um vertical li1 overlap (li.5)
    for {set k 0} {$k <= $n_fingers} {incr k} {
        set xsd [expr {$x0 + $k * $pitch}]
        set cx1 [expr {$xsd - 0.085}]
        set cx2 [expr {$xsd + 0.085}]
        if {$draw_pmos} {
            paint_rect pdc $cx1 2.665 $cx2 2.835
            paint_rect li1 [expr {$xsd - 0.115}] 2.40 [expr {$xsd + 0.115}] 3.10
        }
        if {$draw_nmos} {
            paint_rect ndc $cx1 0.915 $cx2 1.085
            paint_rect li1 [expr {$xsd - 0.115}] 0.81 [expr {$xsd + 0.115}] 1.19
        }
    }
}

# Drop a poly->li1->met1 contact pad centered at (xc, yc) obeying poly.5, li.5, mcon, met1.4/5
proc draw_poly_contact_m1 {xc yc} {
    paint_rect poly  [expr {$xc - 0.165}] [expr {$yc - 0.175}] [expr {$xc + 0.165}] [expr {$yc + 0.175}]
    paint_rect pc    [expr {$xc - 0.085}] [expr {$yc - 0.085}] [expr {$xc + 0.085}] [expr {$yc + 0.085}]
    paint_rect li1   [expr {$xc - 0.135}] [expr {$yc - 0.175}] [expr {$xc + 0.135}] [expr {$yc + 0.175}]
    paint_rect viali [expr {$xc - 0.085}] [expr {$yc - 0.085}] [expr {$xc + 0.085}] [expr {$yc + 0.085}]
    paint_rect met1  [expr {$xc - 0.155}] [expr {$yc - 0.175}] [expr {$xc + 0.155}] [expr {$yc + 0.175}]
}

# Drop a li1->met1 via (mcon / viali) centered at (xc, yc) obeying li.5 and met1.4/5
proc draw_viali_m1 {xc yc} {
    paint_rect li1   [expr {$xc - 0.125}] [expr {$yc - 0.175}] [expr {$xc + 0.125}] [expr {$yc + 0.175}]
    paint_rect viali [expr {$xc - 0.085}] [expr {$yc - 0.085}] [expr {$xc + 0.085}] [expr {$yc + 0.085}]
    paint_rect met1  [expr {$xc - 0.155}] [expr {$yc - 0.175}] [expr {$xc + 0.155}] [expr {$yc + 0.175}]
}

# Drop a met1->met2 via (m2c / via1) centered at (xc, yc) obeying via.4/5 and met2.4/5
proc draw_via1_m2 {xc yc} {
    paint_rect met1 [expr {$xc - 0.155}] [expr {$yc - 0.175}] [expr {$xc + 0.155}] [expr {$yc + 0.175}]
    paint_rect m2c  [expr {$xc - 0.085}] [expr {$yc - 0.085}] [expr {$xc + 0.085}] [expr {$yc + 0.085}]
    paint_rect met2 [expr {$xc - 0.155}] [expr {$yc - 0.175}] [expr {$xc + 0.155}] [expr {$yc + 0.175}]
}

# Label and register an explicit Magic port on a given layer
proc add_port {name layer idx x1 y1 x2 y2} {
    box_um $x1 $y1 $x2 $y2
    label $name c $layer
    select area label
    port make $idx
}

# Standard DRC + GDS + LVS SPICE + RC PEX SPICE export for a cell
proc verify_and_export_cell {cell_name mag_dir out_dir gen_spice_dir} {
    load $cell_name
    select top cell
    drc on
    drc check
    drc catchup
    set drc_cnt [drc list count total]

    set rpt_fp [open "$out_dir/${cell_name}_drc.rpt" w]
    puts $rpt_fp "CELL=$cell_name"
    puts $rpt_fp "DRC_ERRORS=$drc_cnt"
    if {$drc_cnt > 0} {
        box values -10um -10um 500um 500um
        set why_list [drc listall why]
        puts $rpt_fp "DRC_WHY=$why_list"
        puts stderr "DRC FAILED ($drc_cnt) on $cell_name: $why_list"
    }
    close $rpt_fp

    save ${cell_name}
    gds write "$out_dir/${cell_name}.gds"

    # 1) Clean LVS netlist (no parasitic R/C)
    extract do local
    extract all
    ext2spice lvs
    ext2spice subcircuit top on
    ext2spice -o "$gen_spice_dir/${cell_name}.lvs.spice"

    # 2) Post-layout parasitic RC netlist (.pex.spice, cthresh 0 + parasitic R)
    extract do local
    extract all
    ext2sim labels on
    ext2sim
    extresist tolerance 10
    extresist
    ext2spice lvs
    ext2spice cthresh 0
    ext2spice extresist on
    ext2spice subcircuit top on
    ext2spice -o "$gen_spice_dir/${cell_name}.pex.spice"

    foreach tmp [glob -nocomplain ${cell_name}.ext ${cell_name}.sim ${cell_name}.nodes ${cell_name}.res.ext] {
        file delete -force $tmp
    }
}
