// 3D PRINT STL — PETG 40% infill (Qty: 2 identical) — Flat on Z = 0
$fn = 48;
translate([0, 0, 2.0]) rotate([90, 0, 0])
    difference() {
        cube([24.0, 4.0, 29.0], center = true);
        for (rz = [-9.5, 9.5])
            translate([-6.0, 0, rz]) rotate([90, 0, 0]) cylinder(d = 4.15, h = 10.0, center = true);
        translate([-7.0, 0, 0]) rotate([0, 90, 0]) cylinder(d = 2.7, h = 11.0, center = true);
        for (sz = [-10.0, 10.0])
            translate([4.0, 0, sz]) cylinder(d = 2.7, h = 10.0, center = true);
    }
