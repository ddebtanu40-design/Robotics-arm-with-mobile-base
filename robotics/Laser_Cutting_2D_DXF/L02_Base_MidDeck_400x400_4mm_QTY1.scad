// LASER CUT 2D PROFILE — 4.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
L = 400.0; W = 400.0; N = 18.2;

module notched_rect(sx, sy, n) {
    hx = sx/2; hy = sy/2;
    polygon([
        [-hx+n,-hy],[hx-n,-hy],[hx-n,-hy+n],[hx,-hy+n],
        [hx,hy-n],[hx-n,hy-n],[hx-n,hy],[-hx+n,hy],
        [-hx+n,hy-n],[-hx,hy-n],[-hx,-hy+n],[-hx+n,-hy+n]
    ]);
}

module chamfer_rect(sx, sy, c) {
    hx = sx/2; hy = sy/2;
    polygon([[-hx+c,-hy],[hx-c,-hy],[hx,-hy+c],[hx,hy-c],
             [hx-c,hy],[-hx+c,hy],[-hx,hy-c],[-hx,-hy+c]]);
}

difference() {
    notched_rect(L, W, N);
    chamfer_rect(50.0, 50.0, 4.0); // NEMA 17 body pass-through hole
}
