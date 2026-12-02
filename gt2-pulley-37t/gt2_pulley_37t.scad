// 37-tooth GT2 (2 mm pitch) pulley for 8 mm wide belt, 8 mm REX bore, no hub
// All dimensions in mm.
$fn = 96;

teeth        = 37;
pitch        = 2;
pld          = 0.254;                       // GT2 pitch line offset
pitch_d      = teeth * pitch / PI;          // 23.554
od           = pitch_d - 2 * pld;           // 23.046 (tip diameter)
ro           = od / 2;

belt_w       = 8;
tooth_len    = belt_w + 1;                  // 9 mm toothed section
flange_d     = od + 5;                      // ~28 mm
flange_t     = 1.2;

// 8 mm REX shaft bore: intersection of 8 mm round and 7 mm across-flats hex
rex_round    = 8;
rex_af       = 7;
bore_clear   = 0.2;                         // total clearance on the bore

groove_depth = 0.75;                        // GT2 tooth height
groove_r     = 0.6;                         // tooth tip radius incl. clearance
groove_top_w = 1.35;                        // opening width at tip circle

module groove2d() {
    hull() {
        translate([ro - groove_depth + groove_r, 0]) circle(r = groove_r, $fn = 32);
        translate([ro + 0.4, 0]) square([0.8, groove_top_w + 0.5], center = true);
    }
}

module toothed2d() {
    difference() {
        circle(d = od, $fn = 370);
        for (i = [0 : teeth - 1]) rotate(i * 360 / teeth) groove2d();
    }
}

difference() {
    union() {
        // lower flange
        cylinder(d = flange_d, h = flange_t);
        // toothed section
        translate([0, 0, flange_t]) linear_extrude(tooth_len) toothed2d();
        // upper flange
        translate([0, 0, flange_t + tooth_len]) cylinder(d = flange_d, h = flange_t);
    }
    // REX bore
    translate([0, 0, -1]) linear_extrude(100) intersection() {
        circle(d = rex_round + bore_clear, $fn = 96);
        rotate(30) circle(r = (rex_af + bore_clear) / sqrt(3), $fn = 6);
    }
}
