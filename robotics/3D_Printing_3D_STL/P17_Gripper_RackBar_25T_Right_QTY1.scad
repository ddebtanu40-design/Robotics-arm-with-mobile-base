// 3D PRINT STL — PETG/Nylon 100% infill, 0.12 mm layers (Qty: 1) — Flat on Z = 0
$fn = 48;
p = PI * 0.8; z_top = 9.5; z_bot = 5.75; z_tip = 4.0;
pts = concat(
    [[-58.0, z_bot]],
    [for (i = [-22 : 2]) let(yc = i * p)
        each [[yc-0.36*p, z_bot], [yc-0.17*p, z_tip], [yc+0.17*p, z_tip], [yc+0.36*p, z_bot]]],
    [[14.0, z_bot], [14.0, z_top], [-58.0, z_top]]
);
translate([22.0, -6.75, 3.0])
    difference() {
        linear_extrude(height = 6.0, center = true) polygon(pts);
        translate([11.5, 7.6, 0]) rotate([90, 0, 0]) cylinder(d = 2.7, h = 6.0, center = true);
    }
