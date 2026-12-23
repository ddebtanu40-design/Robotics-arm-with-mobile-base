// LASER CUT 2D PROFILE — 4.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
module chamfer_rect(sx, sy, c) {
    hx = sx/2; hy = sy/2;
    polygon([[-hx+c,-hy],[hx-c,-hy],[hx,-hy+c],[hx,hy-c],
             [hx-c,hy],[-hx+c,hy],[-hx,hy-c],[-hx,-hy+c]]);
}

difference() {
    chamfer_rect(164.0, 164.0, 12.0);
    circle(d = 22.6); // NEMA 17 pilot boss
    for (sx = [-15.5, 15.5], sy = [-15.5, 15.5])
        translate([sx, sy]) circle(d = 3.4); // NEMA 17 M3 holes
    for (k = [0 : 7])
        rotate([0, 0, k * 45])
            translate([73.0, 0]) circle(d = 4.4); // Outer slewing ring M4 holes
}
