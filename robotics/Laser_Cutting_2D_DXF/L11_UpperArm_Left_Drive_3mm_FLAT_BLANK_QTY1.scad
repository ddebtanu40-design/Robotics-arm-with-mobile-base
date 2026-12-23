// LASER CUT 2D FLAT BLANK — 3.0 mm 5052-H32 Aluminum Sheet (Qty: 1)
// BEND NOTE: Bend 90 deg inward at X = 66 mm, then 90 deg back at X = 66 + Z_BEND_ADD mm
//            to form the 18 mm Z-step (ID 126 mm at J2 -> ID 90 mm at J3).
// OpenSCAD: Press F6 (Render) -> File -> Export -> Export as DXF or SVG
$fn = 64;
Z_BEND_ADD = 18.0; // Adjust slightly (e.g. 15.5-18.0) per press-brake bend deduction

difference() {
    polygon([
        [-25, -10], [-19, -20], [0, -25],
        [66 + Z_BEND_ADD, -25], [300 + Z_BEND_ADD, -21],
        [316 + Z_BEND_ADD, -16], [321 + Z_BEND_ADD, -8],
        [321 + Z_BEND_ADD,   8], [316 + Z_BEND_ADD, 16],
        [300 + Z_BEND_ADD,  21], [66 + Z_BEND_ADD,  25],
        [0, 25], [-19, 20], [-25, 10]
    ]);
    circle(d = 10.2);                                  // J2 drive hub shaft clearance
    translate([300.0 + Z_BEND_ADD, 0]) circle(d = 10.2); // J3 elbow drive bore
    // 8x M5 cross-rod holes (Ø5.2 mm)
    for (rx = [110, 164, 218, 272], rz = [16, -16])
        translate([rx + Z_BEND_ADD, rz]) circle(d = 5.2);
}
