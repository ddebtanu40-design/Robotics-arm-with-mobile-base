// 3D PRINT STL — PETG 50% infill (Qty: 1) — Flat on Z = 0
$fn = 64;
translate([0, 0, 4.0])
    difference() {
        cylinder(d = 42.0, h = 8.0, center = true);
        cylinder(d = 36.2, h = 10.0, center = true);
    }
