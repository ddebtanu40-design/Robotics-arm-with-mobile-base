// 3D PRINT STL — PETG 40% infill (Qty: 2) — Flat on Z = 0
// Set split_half = "left" or "right" to fit a 220x220 mm bed
split_half = "full"; // [full, left, right]
module bar() { translate([0, 0, 7.0]) cube([363.6, 14.0, 14.0], center = true); }
if (split_half == "full") bar();
else if (split_half == "left")  intersection() { bar(); translate([-200, 0, 10]) cube([400, 40, 40], center = true); }
else if (split_half == "right") intersection() { bar(); translate([ 200, 0, 10]) cube([400, 40, 40], center = true); }
