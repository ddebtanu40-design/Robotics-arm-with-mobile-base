// LASER CUT 2D PROFILE — 4.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
difference() {
    circle(d = 164.0);
    circle(d = 5.4); // NEMA 17 shaft clearance
    for (bx = [-18.0, 18.0], by = [-34.0, 34.0])
        translate([bx, by]) circle(d = 5.4); // J2 cradle M5 mount holes
    for (k = [0 : 7])
        rotate([0, 0, k * 45])
            translate([56.0, 0]) circle(d = 4.4); // Inner slewing ring M4 holes
}
