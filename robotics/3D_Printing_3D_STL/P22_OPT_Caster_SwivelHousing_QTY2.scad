// OPTIONAL 3D PRINT STL — PETG (Qty: 2) — Skip if buying COTS casters
$fn = 48;
translate([0, 0, 4.0])
    difference() {
        cylinder(d = 26.0, h = 8.0, center = true);
        cylinder(d = 10.2, h = 10.0, center = true);
    }
