// 3D PRINT STL — PETG 40% infill (Qty: 1) — Flat on Z = 0
$fn = 48;
translate([-82.0, 10.6, 8.0]) rotate([180, 0, 0])
    difference() {
        linear_extrude(height = 16.0, center = true)
            polygon([[54,8],[64,8],[74,5.5],[80,2.2],[110,2.2],[110,6.2],[107,9.2],[82,11],[66,19],[54,19]]);
        for (bz = [4.0, -4.0])
            translate([57.5, 13.5, bz]) rotate([90, 0, 0]) cylinder(d = 3.2, h = 16.0, center = true);
    }
