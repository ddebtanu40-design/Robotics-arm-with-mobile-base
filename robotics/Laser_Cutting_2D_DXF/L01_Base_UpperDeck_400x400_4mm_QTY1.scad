// LASER CUT 2D PROFILE — 4.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
L = 400.0; W = 400.0; N = 18.2; // Corner notch for 18x18 uprights

module notched_rect(sx, sy, n) {
    hx = sx/2; hy = sy/2;
    polygon([
        [-hx+n,-hy],[hx-n,-hy],[hx-n,-hy+n],[hx,-hy+n],
        [hx,hy-n],[hx-n,hy-n],[hx-n,hy],[-hx+n,hy],
        [-hx+n,hy-n],[-hx,hy-n],[-hx,-hy+n],[-hx+n,-hy+n]
    ]);
}

difference() {
    notched_rect(L, W, N);
    circle(d = 22.05); // Center shaft/bearing clearance
    for (k = [0 : 7])
        rotate([0, 0, k * 45])
            translate([73.0, 0]) circle(d = 4.4); // Outer slewing ring M4 holes
}
