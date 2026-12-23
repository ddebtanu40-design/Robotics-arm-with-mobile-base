// LASER CUT 2D PROFILE — 3.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
wall_pts = concat(
    [[-24.0, -27.0], [24.0, -27.0]],
    [for (k = [0 : 24]) let(a = 180.0 * k / 24.0) [24.0 * cos(a), 24.0 * sin(a)]]
);
difference() {
    polygon(wall_pts);
    circle(d = 16.0); // PG36 motor nose bore
}
