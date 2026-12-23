// LASER CUT 2D FLAT BLANK — 3.0 mm 5052-H32 Aluminum Sheet (Qty: 1)
// BEND NOTE: Mirror bend of Left plate (90 deg inward at X = 66 mm, back at X = 66 + Z_BEND_ADD mm)
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
Z_BEND_ADD = 18.0;

difference() {
    polygon([
        [-25, -10], [-19, -20], [0, -25],
        [66 + Z_BEND_ADD, -25], [300 + Z_BEND_ADD, -21],
        [316 + Z_BEND_ADD, -16], [321 + Z_BEND_ADD, -8],
        [321 + Z_BEND_ADD,   8], [316 + Z_BEND_ADD, 16],
        [300 + Z_BEND_ADD,  21], [66 + Z_BEND_ADD,  25],
        [0, 25], [-19, 20], [-25, 10]
    ]);
    circle(d = 22.05);                                  // J2 NSK 6900ZZ bearing bore
    translate([300.0 + Z_BEND_ADD, 0]) circle(d = 22.05); // J3 NSK 6900ZZ bearing bore
    // 8x M5 cross-rod holes (Ø5.2 mm)
    for (rx = [110, 164, 218, 272], rz = [16, -16])
        translate([rx + Z_BEND_ADD, rz]) circle(d = 5.2);
}
