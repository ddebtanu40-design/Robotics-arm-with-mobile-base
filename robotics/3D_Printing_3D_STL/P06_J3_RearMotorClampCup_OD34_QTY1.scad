// 3D PRINT STL — PETG 50% infill (Qty: 1) — Flat on Z = 0
$fn = 64;
difference() {
    translate([0, 0, 4.0]) cylinder(d = 34.0, h = 8.0, center = true);
    translate([0, 0, 6.5]) cylinder(d = 29.2, h = 5.0, center = true);
}
