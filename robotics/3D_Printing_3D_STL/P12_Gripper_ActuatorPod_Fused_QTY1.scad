// 3D PRINT STL — PETG 35% infill (Qty: 1) — Flat flange on Z = 0
$fn = 48;
module chamfer_plate(sx, sy, sz, ch) {
    hx = sx/2; hy = sy/2; c = min(ch, hx*0.4, hy*0.4);
    linear_extrude(height = sz, center = true)
        polygon([[-hx+c,-hy],[hx-c,-hy],[hx,-hy+c],[hx,hy-c],
                 [hx-c,hy],[-hx+c,hy],[-hx,hy-c],[-hx,-hy+c]]);
}
translate([0, 0, 1.0])
    difference() {
        union() {
            translate([0, 0, 7.0]) chamfer_plate(22.0, 18.0, 12.0, 3.0);
            cube([32.0, 14.0, 2.0], center = true);
        }
        translate([0, 0, 5.5]) cube([18.5, 12.5, 10.0], center = true);
        for (dx = [-13.5, 13.5])
            translate([dx, 0, 0]) cylinder(d = 2.3, h = 8.0, center = true);
    }
