// ==============================================================================
// 110.0 MM (11 CM) PARALLEL SLIDING GRIPPER — 100.0 MM (10 CM) MAX OPENING
// INDIVIDUAL 3D-PRINTABLE PARTS FOR OPENSCAD (2021.01+ COMPATIBLE)
// - Matches exact Blender model: 110.0 mm reach, 100.0 mm max open, 148 mm housing
// - Every individual part sits FLAT ON Z = 0 (zero supports needed)
// - Built-in M3 / M2.5 screw holes + brass bushing toggle + N20 D-shaft option
// - Select "part_mode" in Window -> Customizer, then press F6 -> F7 (Export STL)
// ==============================================================================

/* [Part Selection & Live Controls] */
// "print_plate" lays out all 16 pieces (183 x 185 mm); pick any single part for STL
part_mode          = "print_plate"; // [assembly, print_plate, 01_wrist_clevis, 02_housing_back, 03_housing_top_bot, 04_housing_side, 05_servo_pod, 06_spur_pinion_12t, 07_carriage_L, 08_carriage_R, 09_rack_L, 10_rack_R, 11_paw_L, 12_paw_R, 13_rubber_pad]

// true = OD6.6 x ID4.1 mm brass bushings; false = direct Ø4.25 mm printed bore
use_brass_bushings = true;

// Pinion bore: "Round_4mm" matches Blender 4 mm shaft; "N20_3mm_D" fits N20 motor directly
pinion_shaft_type  = "N20_3mm_D";   // [N20_3mm_D, Round_4mm]

// Assembly preview sliders (active when part_mode == "assembly")
grip_open_mm       = 0;   // [0:0.5:49.8]
wrist_pitch_deg    = 0;   // [-90:1:90]

/* [Fixed Gripper Dimensions (mm)] */
GRIP_LEN           = 110.0; // Wrist pivot center (X=0) -> closed paw tip (X=110)
GRIP_CLEVIS_W      = 68.0;  // Fits 76.0 mm forearm gap with 4.0 mm/side clearance
GRIP_HOUSING_W     = 148.0; // Y in [-74, +74], inner bay [-70, +70] = 140 mm
GRIP_HOUSING_H     = 38.0;  // Z in [-19, +19], inner slot [-14.5, +14.5] = 29 mm
GRIP_MAX_SLIDE     = 49.8;  // 0.4 + 2*49.8 = 100.0 mm (10 cm exact max open)
GRIP_CLOSED_GAP    = 0.4;
GEAR_MOD           = 0.8;
PINION_TEETH       = 12;
PINION_RP          = GEAR_MOD * PINION_TEETH * 0.5; // 4.8 mm pitch radius

$fn = 48;

// Preview colors
c_al_4mm  = [0.72, 0.70, 0.56];
c_al_side = [0.66, 0.68, 0.70];
c_dark    = [0.22, 0.23, 0.25];
c_steel   = [0.62, 0.64, 0.68];
c_bolt    = [0.16, 0.17, 0.19];
c_brass   = [0.84, 0.65, 0.24];
c_rubber  = [0.12, 0.12, 0.13];

// ==============================================================================
// HELPER MODULES
// ==============================================================================
module cyl_x(d, h) {
    rotate([0, 90, 0]) cylinder(d = d, h = h, center = true);
}

module cyl_y(d, h, fn_override = 0) {
    if (fn_override > 0)
        rotate([90, 0, 0]) cylinder(d = d, h = h, center = true, $fn = fn_override);
    else
        rotate([90, 0, 0]) cylinder(d = d, h = h, center = true);
}

module tube_y(od, id_bore, h) {
    difference() {
        cyl_y(od, h);
        cyl_y(id_bore, h + 1.0);
    }
}

module chamfer_plate(sx, sy, sz, ch) {
    hx = sx * 0.5;
    hy = sy * 0.5;
    c  = min(ch, hx * 0.4, hy * 0.4);
    linear_extrude(height = sz, center = true)
        polygon([
            [-hx + c, -hy], [ hx - c, -hy], [ hx, -hy + c], [ hx,  hy - c],
            [ hx - c,  hy], [-hx + c,  hy], [-hx,  hy - c], [-hx, -hy + c]
        ]);
}

// ==============================================================================
// INDIVIDUAL 3D-PRINTABLE PARTS (ASSEMBLY COORDINATE FRAME)
// ==============================================================================

// 01. Wrist Pivot Clevis (Qty 1 — PETG / PLA+)
module part_01_wrist_clevis_asm() {
    r = 14.0;
    x_front = 22.0;
    arc_segs = 18;
    pts = concat(
        [for (k = [0 : arc_segs])
            let(a = 90 + 180 * k / arc_segs)
            [r * cos(a), r * sin(a)]
        ],
        [[x_front, -r], [x_front, r]]
    );
    difference() {
        rotate([90, 0, 0])
            linear_extrude(height = GRIP_CLEVIS_W, center = true)
                polygon(pts);
        // Ø10.2 mm wrist axle bore
        cyl_y(10.2, GRIP_CLEVIS_W + 10.0);
        // 4x M3 pilot holes (Ø2.7 mm, 12 mm deep) on front face X=22
        for (sy = [-24.0, 24.0], sz = [-8.0, 8.0])
            translate([16.0, sy, sz]) cyl_x(2.7, 13.0);
    }
}

// 02. Housing Back Plate — 148 mm Wide (Qty 1 — PETG / PLA+)
module part_02_housing_back_asm() {
    difference() {
        cube([6.0, GRIP_HOUSING_W, GRIP_HOUSING_H], center = true);
        // Center drive shaft bore
        cyl_x(4.4, 14.0);
        // 4x M3 clearance holes to bolt onto wrist clevis
        for (sy = [-24.0, 24.0], sz = [-8.0, 8.0])
            translate([0.0, sy, sz]) cyl_x(3.2, 14.0);
        // 6x M3 clearance holes into Top & Bottom walls (Y = -52, 0, +52)
        for (sy = [-52.0, 0.0, 52.0], sz = [-16.75, 16.75])
            translate([0.0, sy, sz]) cyl_x(3.2, 14.0);
        // 2x M3 clearance holes into Left & Right side walls (Y = +-72)
        for (sy = [-72.0, 72.0])
            translate([0.0, sy, 0.0]) cyl_x(3.2, 14.0);
    }
}

// 03. Housing Top / Bottom Wall — 148 mm Wide (Qty 2 identical — PETG / PLA+)
module part_03_housing_top_bot_asm() {
    difference() {
        cube([24.0, GRIP_HOUSING_W, 4.5], center = true);
        // 3x M3 pilot holes on back edge (X_local = -12 -> X_world = 28)
        for (sy = [-52.0, 0.0, 52.0])
            translate([-7.0, sy, 0.0]) cyl_x(2.7, 11.0);
        // 2x M3 vertical holes at Y = +-72, X_local = +4 (clears rails by 10 mm)
        for (sy = [-72.0, 72.0])
            translate([4.0, sy, 0.0]) cylinder(d = 3.2, h = 10.0, center = true);
        // 2x M2.5 mounting holes for top actuator pod (Y = +-12 mm)
        for (sy = [-12.0, 12.0])
            translate([-3.0, sy, 0.0]) cylinder(d = 2.7, h = 10.0, center = true);
    }
}

// 04. Housing Left / Right Side Wall (Qty 2 identical — PETG / PLA+)
module part_04_housing_side_asm() {
    difference() {
        cube([24.0, 4.0, 29.0], center = true);
        // Twin Ø4.15 mm guide rail bores at X_local = -6 (X_world = 34), Z = +-9.5
        for (rz = [-9.5, 9.5])
            translate([-6.0, 0.0, rz]) cyl_y(4.15, 10.0);
        // 1x M3 pilot hole on back edge (X_local = -12)
        translate([-7.0, 0.0, 0.0]) cyl_x(2.7, 11.0);
        // 2x M3 pilot holes on top & bottom edges at X_local = +4 (10 mm ahead of rails)
        for (sz = [-10.0, 10.0])
            translate([4.0, 0.0, sz]) cylinder(d = 2.7, h = 10.0, center = true);
    }
}

// 05. Top Micro-Actuator Pod (Qty 1 — PETG / PLA+)
module part_05_servo_pod_asm() {
    difference() {
        union() {
            chamfer_plate(22.0, 18.0, 12.0, 3.0);
            translate([0.0, 0.0, -4.5])
                chamfer_plate(12.0, 30.0, 3.0, 2.0);
        }
        translate([0.0, 0.0, -1.5])
            cube([18.5, 12.5, 10.0], center = true);
        for (sy = [-12.0, 12.0])
            translate([0.0, sy, -4.5]) cylinder(d = 2.7, h = 8.0, center = true);
    }
}

// 06. 12-Tooth Spur Pinion Gear (Qty 1 — PETG / Nylon)
module part_06_spur_pinion_12t_asm(thickness = 6.0) {
    ro = PINION_RP + GEAR_MOD;          // 5.60 mm
    rr = PINION_RP - 1.1875 * GEAR_MOD; // 3.85 mm
    phase = 180.0 / PINION_TEETH;
    pts = [
        for (i = [0 : PINION_TEETH - 1])
            let(ac = 360.0 * i / PINION_TEETH + phase)
            each [
                [rr * cos(ac - 10.5), rr * sin(ac - 10.5)],
                [ro * cos(ac -  4.8), ro * sin(ac -  4.8)],
                [ro * cos(ac +  4.8), ro * sin(ac +  4.8)],
                [rr * cos(ac + 10.5), rr * sin(ac + 10.5)]
            ]
    ];
    difference() {
        rotate([90, 0, 90])
            linear_extrude(height = thickness, center = true)
                polygon(pts);
        if (pinion_shaft_type == "N20_3mm_D") {
            // Ø3.05 mm D-bore (2.58 mm across flat) for direct N20 shaft fit
            intersection() {
                cyl_x(3.05, thickness + 2.0);
                translate([0, 0, -0.235]) cube([thickness + 3.0, 4.0, 2.58], center = true);
            }
        } else {
            // Ø4.05 mm round bore for 4 mm steel drive shaft
            cyl_x(4.05, thickness + 2.0);
        }
    }
}

// 07 & 08. Sliding Carriage Left (+1) / Right (-1) (Qty 1 each — PETG / PLA+)
module part_carriage_asm(sgn = 1) {
    bore_d = use_brass_bushings ? 6.65 : 4.25;
    difference() {
        union() {
            translate([35.0, sgn * 13.5, 0.0])
                cube([12.0, 11.0, 26.0], center = true);
            translate([47.5, sgn * 13.5, sgn * 4.5])
                cube([13.0, 11.0, 15.0], center = true);
        }
        translate([34.0, sgn * 13.5,  9.5]) cyl_y(bore_d, 18.0);
        translate([34.0, sgn * 13.5, -9.5]) cyl_y(bore_d, 18.0);
        // 2x M3 pilot holes on outer face for jaw paw bolts
        for (bz = (sgn > 0 ? [4.5, -0.5] : [-4.5, 0.5]))
            translate([50.5, sgn * 15.0, bz]) cyl_y(2.7, 9.0);
        // 2x M2.5 pilot holes for 25T rack bar mounting
        for (by = [11.0, 16.0])
            translate([46.0, sgn * by, sgn * 9.0]) cylinder(d = 2.2, h = 8.0, center = true);
    }
}

// 09 & 10. 25-Tooth Sliding Rack Bar Left (+1) / Right (-1) — 77 mm Long (Qty 1 each — PETG / Nylon)
module part_rack_asm(sgn = 1, thickness = 6.0) {
    p = PI * GEAR_MOD;
    spine_y0 = -58.0; // Extended for full 100 mm (10 cm) jaw opening
    spine_y1 =  19.0; // Flush with carriage outer face (1.2 mm clear of +-70 wall at max open)
    z_top = 9.5;
    z_bot = 5.75;
    z_tip = 4.0;
    pts = concat(
        [[spine_y0, z_bot]],
        [for (i = [-22 : 2])
            let(yc = i * p)
            each [
                [yc - 0.36 * p, z_bot],
                [yc - 0.17 * p, z_tip],
                [yc + 0.17 * p, z_tip],
                [yc + 0.36 * p, z_bot]
            ]
        ],
        [[spine_y1, z_bot], [spine_y1, z_top], [spine_y0, z_top]]
    );
    rotate([sgn > 0 ? 0 : 180, 0, 0])
        difference() {
            rotate([90, 0, 90])
                linear_extrude(height = thickness, center = true)
                    polygon(pts);
            // 2x M2.5 clearance holes over carriage (Y = 11 & 16 mm)
            for (by = [11.0, 16.0])
                translate([0.0, by, 7.6]) cylinder(d = 2.7, h = 6.0, center = true);
        }
}

// 11 & 12. Contoured Jaw Paw Left (+1) / Right (-1) (Qty 1 each — PETG / PLA+)
module part_paw_asm(sgn = 1) {
    ys = GRIP_CLOSED_GAP * 0.5 + 2.0; // 2.2 mm pad seat
    rotate([sgn > 0 ? 0 : 180, 0, 0])
        difference() {
            union() {
                linear_extrude(height = 16.0, center = true)
                    polygon([
                        [54.0, 8.0], [64.0, 8.0], [74.0, 5.5], [80.0, ys],
                        [GRIP_LEN, ys], [GRIP_LEN, ys + 4.0], [GRIP_LEN - 3.0, ys + 7.0],
                        [82.0, 11.0], [66.0, 19.0], [54.0, 19.0]
                    ]);
                // Outer mounting tab overlapping carriage face
                translate([50.0, 20.25, 2.0])
                    cube([8.0, 2.5, 11.0], center = true);
            }
            for (bz = [4.5, -0.5])
                translate([50.5, 20.25, bz]) cyl_y(3.2, 6.0);
        }
}

// 13. Serrated Flexible Grip Pad (Qty 2 identical — TPU 95A)
module part_13_rubber_pad_asm(sgn = 1) {
    x0 = 80.0;
    x1 = GRIP_LEN;
    y_in = GRIP_CLOSED_GAP * 0.5;
    y_out = y_in + 2.0;
    grooves = 4;
    step = (x1 - x0 - 4.0) / (grooves + 1);
    pts = concat(
        [[x0, y_in]],
        [for (k = [0 : grooves - 1])
            let(xc = x0 + 2.0 + (k + 1) * step)
            each [
                [xc - 0.9, y_in],
                [xc - 0.5, y_in + 0.5],
                [xc + 0.5, y_in + 0.5],
                [xc + 0.9, y_in]
            ]
        ],
        [[x1, y_in], [x1, y_out], [x0, y_out]]
    );
    rotate([sgn > 0 ? 0 : 180, 0, 0])
        linear_extrude(height = 14.0, center = true)
            polygon(pts);
}

// ==============================================================================
// VERIFIED FLAT-ON-BED PRINT ORIENTATIONS (EXACT Z = 0, CENTERED AT X=0, Y=0)
// ==============================================================================
module print_01_wrist_clevis()    { translate([  0.0,   0.0,  22.0]) rotate([  0, 90, 90]) part_01_wrist_clevis_asm(); }
module print_02_housing_back()    { translate([  0.0,   0.0,   3.0]) rotate([  0, 90, 90]) part_02_housing_back_asm(); }
module print_03_housing_top_bot() { translate([  0.0,   0.0,  2.25]) rotate([  0,  0, 90]) part_03_housing_top_bot_asm(); }
module print_04_housing_side()    { translate([  0.0,   0.0,   2.0]) rotate([ 90,  0,  0]) part_04_housing_side_asm(); }
module print_05_servo_pod()       { translate([  0.0,   0.0,   6.0])                       part_05_servo_pod_asm(); }
module print_06_spur_pinion_12t() { translate([  0.0,   0.0,   3.0]) rotate([  0, 90,  0]) part_06_spur_pinion_12t_asm(6.0); }
module print_07_carriage_L()      { translate([-41.5,   0.0,  19.0]) rotate([-90,  0,  0]) part_carriage_asm(1); }
module print_08_carriage_R()      { translate([-41.5,   0.0,  19.0]) rotate([ 90,  0,  0]) part_carriage_asm(-1); }
module print_09_rack_L()          { translate([-19.5, -6.75,   3.0]) rotate([  0, 90, 90]) part_rack_asm(1, 6.0); }
module print_10_rack_R()          { translate([ 19.5,  6.75,   3.0]) rotate([  0, 90, 90]) part_rack_asm(-1, 6.0); }
module print_11_paw_L()           { translate([-78.0,-11.85,   8.0])                       part_paw_asm(1); }
module print_12_paw_R()           { translate([-78.0, 11.85,   8.0])                       part_paw_asm(-1); }
module print_13_rubber_pad()      { translate([-95.0,  -1.2,   7.0])                       part_13_rubber_pad_asm(1); }

// ==============================================================================
// FULL BUILD PLATE LAYOUT (ALL 16 PIECES AT Z = 0, FOOTPRINT 183 x 185 MM)
// ==============================================================================
module full_print_plate() {
    // Row 1: Housing Back Plate (148 mm) + Top Pod
    color(c_dark)    translate([-25, -75, 0]) print_02_housing_back();
    color(c_dark)    translate([ 72, -75, 0]) print_05_servo_pod();

    // Row 2: Top Wall + Side Wall #1
    color(c_dark)    translate([-25, -36, 0]) print_03_housing_top_bot();
    color(c_dark)    translate([ 72, -36, 0]) print_04_housing_side();

    // Row 3: Bottom Wall + Side Wall #2
    color(c_dark)    translate([-25,  -2, 0]) print_03_housing_top_bot();
    color(c_dark)    translate([ 72,  -2, 0]) print_04_housing_side();

    // Row 4: Wrist Clevis, Left/Right Carriages, 12T Pinion
    color(c_dark)    translate([-64,  34, 0]) print_01_wrist_clevis();
    color(c_al_side) translate([ -6,  34, 0]) print_07_carriage_L();
    color(c_al_side) translate([ 28,  34, 0]) print_08_carriage_R();
    color(c_brass)   translate([ 62,  34, 0]) print_06_spur_pinion_12t();

    // Row 5: Left/Right 110 mm Paws + 2x TPU Grip Pads
    color(c_al_4mm)  translate([-64,  66, 0]) print_11_paw_L();
    color(c_al_4mm)  translate([  8,  66, 0]) print_12_paw_R();
    color(c_rubber)  translate([ 66,  60, 0]) print_13_rubber_pad();
    color(c_rubber)  translate([ 66,  70, 0]) print_13_rubber_pad();

    // Row 6: Left & Right 25T Rack Bars (77 mm each)
    color(c_steel)   translate([-48,  88, 0]) print_09_rack_L();
    color(c_steel)   translate([ 42,  88, 0]) print_10_rack_R();
}

// ==============================================================================
// FULL ASSEMBLED PREVIEW (3D-PRINTED PARTS + COTS HARDWARE)
// ==============================================================================
module full_assembly(open_mm = 0, pitch_deg = 0) {
    pinion_deg = -(open_mm / PINION_RP) * (180.0 / PI);
    half_w = GRIP_HOUSING_W * 0.5;
    rotate([0, pitch_deg, 0]) {
        color(c_dark) {
            part_01_wrist_clevis_asm();
            translate([25.0,  0.0,           0.0])  part_02_housing_back_asm();
            translate([40.0,  0.0,          16.75]) part_03_housing_top_bot_asm();
            translate([40.0,  0.0,         -16.75]) part_03_housing_top_bot_asm();
            translate([40.0,  half_w - 2.0,  0.0])  part_04_housing_side_asm();
            translate([40.0, -(half_w - 2.0),0.0])  part_04_housing_side_asm();
            translate([37.0,  0.0,          25.0])  part_05_servo_pod_asm();
        }
        color(c_brass) translate([46.0, 0.0, 0.0]) rotate([pinion_deg, 0, 0]) part_06_spur_pinion_12t_asm(6.0);

        // COTS metal hardware (wrist axle, spacers, 146 mm guide rails, drive shaft)
        color(c_steel) cyl_y(10.0, 94.0);
        for (sgn = [1, -1]) {
            color(c_brass) translate([0.0, sgn * 36.0,  0.0]) tube_y(14.0, 10.1, 4.0);
            color(c_bolt)  translate([0.0, sgn * 43.25, 0.0]) cyl_y(15.0, 4.5, 6);
        }
        for (rz = [9.5, -9.5]) {
            color(c_steel) translate([34.0, 0.0, rz]) cyl_y(4.0, GRIP_HOUSING_W - 2.0);
            for (sgn = [1, -1])
                color(c_bolt) translate([34.0, sgn * (half_w + 0.9), rz]) cyl_y(5.6, 1.8);
        }
        color(c_steel) translate([35.5, 0.0, 0.0]) cyl_x(pinion_shaft_type == "N20_3mm_D" ? 3.0 : 4.0, 28.0);

        // Left (+Y) and Right (-Y) sliding sub-assemblies
        for (sgn = [1, -1]) {
            translate([0.0, sgn * open_mm, 0.0]) {
                color(c_al_side) part_carriage_asm(sgn);
                color(c_steel)   translate([46.0, 0.0, 0.0]) part_rack_asm(sgn, 6.0);
                color(c_al_4mm)  part_paw_asm(sgn);
                color(c_rubber)  part_13_rubber_pad_asm(sgn);
                if (use_brass_bushings)
                    color(c_brass) for (rz = [9.5, -9.5])
                        translate([34.0, sgn * 13.5, rz]) tube_y(6.6, 4.1, 12.0);
            }
        }
    }
}

// ==============================================================================
// DISPATCH
// ==============================================================================
if      (part_mode == "assembly")           full_assembly(grip_open_mm, wrist_pitch_deg);
else if (part_mode == "print_plate")        full_print_plate();
else if (part_mode == "01_wrist_clevis")    print_01_wrist_clevis();
else if (part_mode == "02_housing_back")    print_02_housing_back();
else if (part_mode == "03_housing_top_bot") print_03_housing_top_bot();
else if (part_mode == "04_housing_side")    print_04_housing_side();
else if (part_mode == "05_servo_pod")       print_05_servo_pod();
else if (part_mode == "06_spur_pinion_12t") print_06_spur_pinion_12t();
else if (part_mode == "07_carriage_L")      print_07_carriage_L();
else if (part_mode == "08_carriage_R")      print_08_carriage_R();
else if (part_mode == "09_rack_L")          print_09_rack_L();
else if (part_mode == "10_rack_R")          print_10_rack_R();
else if (part_mode == "11_paw_L")           print_11_paw_L();
else if (part_mode == "12_paw_R")           print_12_paw_R();
else if (part_mode == "13_rubber_pad")      print_13_rubber_pad();