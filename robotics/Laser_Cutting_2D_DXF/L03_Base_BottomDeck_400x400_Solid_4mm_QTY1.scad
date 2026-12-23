// LASER CUT 2D PROFILE — 4.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
L = 400.0; W = 400.0; N = 18.2;
include_caster_mount_holes = true; // Set false for completely uncut floor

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
    if (include_caster_mount_holes)
        for (cy = [-115.0, 115.0], ox = [-15.0, 15.0], oy = [-15.0, 15.0])
            translate([125.0 + ox, cy + oy]) circle(d = 3.4);
}
