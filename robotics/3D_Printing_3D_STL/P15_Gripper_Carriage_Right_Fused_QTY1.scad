// 3D PRINT STL — PETG 50% infill (Qty: 1) — Flat outer face on Z = 0
use_brass_bushings = true; // true: Ø6.7 mm bore | false: Ø4.25 mm direct rail bore
$fn = 48;
bore_d = use_brass_bushings ? 6.7 : 4.25;
translate([-41.5, 0, 19.0]) rotate([90, 0, 0])
    difference() {
        union() {
            translate([35.0, -13.5,  0.0]) cube([12.0, 11.0, 26.0], center = true);
            translate([47.5, -13.5, -4.5]) cube([13.0, 11.0, 15.0], center = true);
        }
        translate([34.0, -13.5,  9.5]) rotate([90, 0, 0]) cylinder(d = bore_d, h = 18.0, center = true);
        translate([34.0, -13.5, -9.5]) rotate([90, 0, 0]) cylinder(d = bore_d, h = 18.0, center = true);
        translate([46.0, -11.5, -9.0]) cylinder(d = 2.2, h = 8.0, center = true);
        for (bz = [-4.0, 0.0])
            translate([50.0, -13.5, bz]) rotate([0, 90, 0]) cylinder(d = 2.7, h = 9.0, center = true);
    }
