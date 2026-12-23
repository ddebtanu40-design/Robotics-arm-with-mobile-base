// 3D PRINT STL — PETG 40% infill (Qty: 1) — Flat front face on Z = 0
$fn = 48;
pts = concat(
    [for (k = [0 : 18]) let(a = 90 + 180 * k / 18) [14.0 * cos(a), 14.0 * sin(a)]],
    [[22.0, -14.0], [22.0, 14.0]]
);
translate([0, 0, 22.0]) rotate([0, 90, 90])
    difference() {
        rotate([90, 0, 0]) linear_extrude(height = 68.0, center = true) polygon(pts);
        rotate([90, 0, 0]) cylinder(d = 10.2, h = 78.0, center = true);
        for (sy = [-24.0, 24.0], sz = [-8.0, 8.0])
            translate([16.0, sy, sz]) rotate([0, 90, 0]) cylinder(d = 2.7, h = 13.0, center = true);
    }
