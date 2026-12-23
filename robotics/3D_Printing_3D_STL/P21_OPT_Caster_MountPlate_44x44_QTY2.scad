// OPTIONAL 3D PRINT STL — PETG (Qty: 2) — Skip if buying COTS casters
$fn = 48;
hx = 22.0; hy = 22.0; c = 5.0;
translate([0, 0, 2.0])
    difference() {
        linear_extrude(height = 4.0, center = true)
            polygon([[-hx+c,-hy],[hx-c,-hy],[hx,-hy+c],[hx,hy-c],[hx-c,hy],[-hx+c,hy],[-hx,hy-c],[-hx,-hy+c]]);
        for (ox = [-15.0, 15.0], oy = [-15.0, 15.0])
            translate([ox, oy, 0]) cylinder(d = 3.4, h = 8.0, center = true);
    }
