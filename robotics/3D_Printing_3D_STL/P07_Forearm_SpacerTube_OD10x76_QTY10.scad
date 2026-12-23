// 3D PRINT STL — PETG 100% infill (Qty: 10) — Standing upright on Z = 0
$fn = 48;
translate([0, 0, 38.0])
    difference() {
        cylinder(d = 10.0, h = 76.0, center = true);
        cylinder(d = 5.2,  h = 78.0, center = true);
    }
