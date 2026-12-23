// LASER CUT 2D PROFILE — 3.0 mm Aluminum Sheet (Qty: 1)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
difference() {
    hull() {
        circle(r = 20.0);
        translate([300.0, 0]) circle(r = 18.0);
    }
    circle(d = 10.2);                 // J3 idler shaft bore
    translate([300.0, 0]) circle(d = 10.1); // Wrist axle bore
    // 10x M5 cross-rod holes (Ø5.2 mm)
    for (rx = [52, 104, 156, 208, 260], rz = [12, -12])
        translate([rx, rz]) circle(d = 5.2);
}
