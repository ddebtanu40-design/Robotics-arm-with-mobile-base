// 3D PRINT STL — PETG/Nylon 100% infill, 0.12 mm layers (Qty: 1) — Flat on Z = 0
pinion_shaft_type = "N20_3mm_D"; // [N20_3mm_D, Round_4mm]
$fn = 48;
m = 0.8; teeth = 12; rp = m*teeth/2; ro = rp + m; rr = rp - 1.1875*m; phase = 180/teeth;
pts = [
    for (i = [0 : teeth - 1])
        let(ac = 360.0 * i / teeth + phase)
        each [[rr*cos(ac-10.5), rr*sin(ac-10.5)], [ro*cos(ac-4.8), ro*sin(ac-4.8)],
              [ro*cos(ac+4.8),  ro*sin(ac+4.8)],  [rr*cos(ac+10.5), rr*sin(ac+10.5)]]
];
translate([0, 0, 3.0])
    difference() {
        linear_extrude(height = 6.0, center = true) polygon(pts);
        if (pinion_shaft_type == "N20_3mm_D") {
            intersection() {
                cylinder(d = 3.05, h = 8.0, center = true);
                translate([0, -0.235, 0]) cube([4.0, 2.58, 9.0], center = true);
            }
        } else {
            cylinder(d = 4.05, h = 8.0, center = true);
        }
    }
