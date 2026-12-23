// LASER CUT 2D PROFILE — 3.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
difference() {
    square([48.0, 118.0], center = true);
    for (bx = [-18.0, 18.0], by = [-34.0, 34.0])
        translate([bx, by]) circle(d = 5.4);
}
