// 3D PRINT STL — PETG 40% infill (Qty: 1) — Flat on Z = 0
$fn = 48;
translate([0, 0, 3.0])
    difference() {
        cube([148.0, 38.0, 6.0], center = true);
        cylinder(d = 4.4, h = 10.0, center = true);
        for (sy = [-24.0, 24.0], sz = [-8.0, 8.0])
            translate([sy, sz, 0]) cylinder(d = 3.2, h = 10.0, center = true);
        for (sy = [-52.0, 0.0, 52.0], sz = [-16.75, 16.75])
            translate([sy, sz, 0]) cylinder(d = 3.2, h = 10.0, center = true);
        for (sy = [-72.0, 72.0])
            translate([sy, 0, 0]) cylinder(d = 3.2, h = 10.0, center = true);
    }
