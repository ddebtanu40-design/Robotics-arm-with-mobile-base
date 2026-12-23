// OPTIONAL 3D PRINT STL — PETG (Qty: 2) — Skip if buying COTS casters
hx = 12.0; hy = 12.0; c = 4.0;
translate([0, 0, 1.5]) linear_extrude(height = 3.0, center = true)
    polygon([[-hx+c,-hy],[hx-c,-hy],[hx,-hy+c],[hx,hy-c],[hx-c,hy],[-hx+c,hy],[-hx,hy-c],[-hx,-hy+c]]);
