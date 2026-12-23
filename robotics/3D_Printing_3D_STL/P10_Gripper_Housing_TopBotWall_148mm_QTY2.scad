// 3D PRINT STL — PETG 40% infill (Qty: 2 identical) — Flat on Z = 0
$fn = 48;
translate([0, 0, 2.25]) rotate([0, 0, 90])
    difference() {
        cube([24.0, 148.0, 4.5], center = true);
        for (sy = [-52.0, 0.0, 52.0])
            translate([-7.0, sy, 0]) rotate([0, 90, 0]) cylinder(d = 2.7, h = 11.0, center = true);
        for (sy = [-72.0, 72.0])
            translate([4.0, sy, 0]) cylinder(d = 3.2, h = 10.0, center = true);
        for (dx = [-13.5, 13.5])
            translate([-3.0 + dx, 0, 0]) cylinder(d = 2.2, h = 10.0, center = true);
    }
