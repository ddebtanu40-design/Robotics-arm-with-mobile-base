// OPTIONAL 3D PRINT STL — PETG 50% infill (Qty: 2) — Skip if buying COTS wheels
$fn = 64;
translate([0, 0, 14.0])
    difference() {
        cylinder(d = 77.0, h = 28.0, center = true);
        cylinder(d = 22.0, h = 30.0, center = true);
    }
