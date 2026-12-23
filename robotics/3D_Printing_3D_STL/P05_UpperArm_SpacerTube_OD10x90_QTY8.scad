// 3D PRINT STL — PETG 100% infill (Qty: 8) — Standing upright on Z = 0
// (Print upright with brim for roundest M5 bore, or rotate [0,90,0] for horizontal strength)
$fn = 48;
translate([0, 0, 45.0])
    difference() {
        cylinder(d = 10.0, h = 90.0, center = true);
        cylinder(d = 5.2,  h = 92.0, center = true);
    }
