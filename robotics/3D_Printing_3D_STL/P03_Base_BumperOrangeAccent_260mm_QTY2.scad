// 3D PRINT STL — Orange PLA+/PETG (Qty: 2) — Flat on Z = 0
split_half = "full"; // [full, left, right]
module strip() { translate([0, 0, 1.25]) cube([260.0, 6.0, 2.5], center = true); }
if (split_half == "full") strip();
else if (split_half == "left")  intersection() { strip(); translate([-150, 0, 5]) cube([300, 20, 20], center = true); }
else if (split_half == "right") intersection() { strip(); translate([ 150, 0, 5]) cube([300, 20, 20], center = true); }
