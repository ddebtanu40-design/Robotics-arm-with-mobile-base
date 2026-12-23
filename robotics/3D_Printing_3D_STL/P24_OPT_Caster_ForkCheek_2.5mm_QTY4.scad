// OPTIONAL 3D PRINT STL — PETG (Qty: 4) — Skip if buying COTS casters
$fn = 48;
ax_z = -15.5; r_ax = 7.5; segs = 14;
pts = concat(
    [[-8.0, 0.0], [9.0, 0.0], [9.0, -4.5]],
    [for (k = [0 : segs]) let(a = 15.0 - 210.0 * k / segs) [-12.0 + r_ax * cos(a), ax_z + r_ax * sin(a)]],
    [[-8.0, -4.5]]
);
translate([6.0, 8.0, 1.25])
    difference() {
        linear_extrude(height = 2.5, center = true) polygon(pts);
        translate([-12.0, ax_z, 0]) cylinder(d = 5.2, h = 6.0, center = true);
    }
