// OPTIONAL 3D PRINT STL — TPU 95A (Qty: 2) — Skip if buying COTS wheels
$fn = 64;
lug_pairs = 24; segs = lug_pairs * 2; ro_hi = 62.5; ro_lo = 59.7;
pts = [for (i = [0 : segs - 1]) let(a = 360.0*i/segs, ro = (i%2==0)?ro_hi:ro_lo) [ro*cos(a), ro*sin(a)]];
translate([0, 0, 17.0])
    difference() {
        linear_extrude(height = 34.0, center = true) polygon(pts);
        cylinder(d = 76.0, h = 38.0, center = true);
    }
