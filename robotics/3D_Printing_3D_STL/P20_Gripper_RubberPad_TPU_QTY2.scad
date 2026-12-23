// 3D PRINT STL — TPU 95A, 20% infill (Qty: 2 identical) — Flat on Z = 0
x0 = 80.0; x1 = 110.0; y_in = 0.2; y_out = 2.2; step = (x1 - x0 - 4.0) / 5.0;
pts = concat(
    [[x0, y_in]],
    [for (k = [0 : 3]) let(xc = x0 + 2.0 + (k + 1) * step)
        each [[xc-0.9, y_in], [xc-0.5, y_in+0.5], [xc+0.5, y_in+0.5], [xc+0.9, y_in]]],
    [[x1, y_in], [x1, y_out], [x0, y_out]]
);
translate([-95.0, -1.2, 7.0]) linear_extrude(height = 14.0, center = true) polygon(pts);
