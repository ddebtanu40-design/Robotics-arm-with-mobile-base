// LASER CUT 2D PROFILE — 4.0 mm Aluminum Sheet (Qty: 2 identical)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
include_gearbox_m3_holes = true;

difference() {
    square([204.0, 75.0], center = true);
    // Rear 2WD axle clearance hole (X=-135 vs -79.5 = -55.5; Z=-166 vs -144 = -22.0)
    translate([-55.5, -22.0]) circle(d = 18.0);
    if (include_gearbox_m3_holes)
        for (dx = [-10.0, 10.0], dz = [-10.0, 10.0])
            translate([-55.5 + dx, -22.0 + dz]) circle(d = 3.2);
}
