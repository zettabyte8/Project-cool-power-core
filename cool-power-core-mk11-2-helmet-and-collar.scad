// ============================================================================
// COOL POWER CORE (CPC-Mk11.2) - PARAMETRIC WEARABLE CAD SUITE
// Module 1: 180mm Electro-Permanent Magnetic (EPM) Quick-Doff Neck Ring (1.8s)
// Module 2: CPC-H01 Backpack-Free Occipital Micro-Core Life-Support Helmet (2.48 kg)
// Governance: Includes <10ms Optical LIBS Virgin-Biomass Lockout Port (ERR-P05)
// ============================================================================

$fn = 96;

// --- PARAMETERS ---
neck_id = 180.0;           // Inner physiological clearance (mm)
neck_od = 224.0;           // Outer collar diameter (mm)
collar_h = 28.0;           // Total axial height of split EPM ring (mm)
epm_pole_count = 16;       // NdFeB / AlNiCo reversible magnetic poles
seal_groove_w = 4.2;       // Dual-lip pneumatic silicone seal channel width (mm)
seal_groove_d = 3.0;       // Seal groove depth (mm)

helmet_r = 128.0;          // Outer polycarbonate/aramid shell radius (mm)
wall_t = 4.5;              // Structural shell wall thickness (mm)
occipital_pod_w = 136.0;   // Occipital micro-core housing width (mm)
occipital_pod_h = 92.0;    // Occipital micro-core housing height (mm)
occipital_pod_d = 54.0;    // Occipital pod depth behind shell (mm)

// --- MODULE 1: 180mm EPM QUICK-DOFF NECK RING ---
module epm_neck_ring(exploded = false) {
    z_off = exploded ? 24.0 : 0.0;
    
    // Lower Shoulder-Yoke Ring (Passive High-Permeability Steel Keeper + Pneumatic Lip)
    color([0.25, 0.30, 0.38])
    difference() {
        cylinder(h = collar_h/2, d = neck_od);
        translate([0, 0, -1]) cylinder(h = collar_h/2 + 2, d = neck_id);
        // Dual-lip pneumatic silicone seal channel (+450 Pa overpressure seal)
        translate([0, 0, collar_h/2 - seal_groove_d])
            difference() {
                cylinder(h = seal_groove_d + 1, d = neck_id + 14.0);
                translate([0, 0, -1]) cylinder(h = seal_groove_d + 3, d = neck_id + 14.0 - 2*seal_groove_w);
            }
    }

    // Upper Helmet-Base Ring (16x Electro-Permanent Magnetic Actuators + Release Latch)
    translate([0, 0, collar_h/2 + z_off]) {
        color([0.15, 0.55, 0.85])
        difference() {
            cylinder(h = collar_h/2, d = neck_od);
            translate([0, 0, -1]) cylinder(h = collar_h/2 + 2, d = neck_id);
            // Alignment keyway slots
            for (a = [0 : 90 : 270]) {
                rotate([0, 0, a])
                translate([neck_id/2 + 11, 0, -0.5])
                    cylinder(h = 4.5, d = 6.0);
            }
        }
        // 16x EPM Magnetic Pole Inserts
        color([0.90, 0.65, 0.15])
        for (i = [0 : epm_pole_count - 1]) {
            rotate([0, 0, i * (360 / epm_pole_count)])
            translate([(neck_id + neck_od)/4, 0, 2.0])
                cylinder(h = collar_h/2 - 4.0, d = 10.0);
        }
        // Dual Chin-Side Thumb Emergency Release Switches (1.8s Pulse Demagnetize)
        color([0.90, 0.20, 0.25])
        for (side = [-1, 1]) {
            rotate([0, 0, side * 38])
            translate([neck_od/2 - 1, -8, 3])
                cube([6, 16, 8]);
        }
    }
}

// --- MODULE 2: CPC-H01 BACKPACK-FREE HELMET ASSEMBLY ---
module cpc_h01_helmet(cutaway = false) {
    difference() {
        union() {
            // Main Cranial Dome (Polycarbonate + Aramid + 12mm Aerogel Thermal Liner)
            translate([0, 0, 125])
            color([0.88, 0.91, 0.95, 0.92])
            difference() {
                scale([0.94, 1.06, 1.02]) sphere(r = helmet_r);
                scale([0.94, 1.06, 1.02]) sphere(r = helmet_r - wall_t);
                // Bottom neck opening
                translate([-160, -160, -160]) cube([320, 320, 62]);
                // Front wide-FOV panoramic visor cutout
                translate([-92, -160, -38]) cube([184, 150, 96]);
            }

            // Panoramic Anti-Fog Graphene-Heated Visor
            translate([0, 0, 125])
            color([0.10, 0.75, 0.90, 0.42])
            intersection() {
                scale([0.945, 1.065, 1.025]) sphere(r = helmet_r - 1.0);
                translate([-90, -155, -36]) cube([180, 145, 92]);
            }

            // Occipital Micro-Core Pod (12x18mm Opposed-Piston + 24kV ZVS Plasma + SCR)
            // Positioned behind C1/atlas pivot to maintain +14mm neutral CG balance
            translate([-occipital_pod_w/2, 92, 68]) {
                color([0.18, 0.22, 0.28])
                cube([occipital_pod_w, occipital_pod_d, occipital_pod_h]);

                // Graphene Crown Heat-Pipe Fin Array (Radiates 117 W_th upward away from wearer)
                color([0.12, 0.14, 0.18])
                for (fx = [12 : 11 : occipital_pod_w - 12]) {
                    translate([fx, 6, occipital_pod_h])
                        cube([3.0, occipital_pod_d - 12, 18.0]);
                }

                // Optical LIBS Virgin-Biomass Lockout Sensor Port (ERR-P05 <10ms Gate)
                color([0.15, 0.85, 0.45])
                translate([occipital_pod_w/2, occipital_pod_d + 1, 24])
                    rotate([90, 0, 0]) cylinder(h = 6, d = 12);
            }

            // Dual Cheek-Mounted 80g Waste-Fuel Micro-Cartridges (8.17 hr Runtime)
            for (side = [-1, 1]) {
                translate([side * 96, -28, 62])
                rotate([18, 0, 0])
                color([0.95, 0.55, 0.10])
                    cylinder(h = 74, d = 34, center = true);
            }

            // Integrated 180mm EPM Quick-Doff Neck Collar
            translate([0, 8, 12])
                epm_neck_ring(exploded = false);
        }

        // Optional Half-Section Cutaway for Engineering Inspection
        if (cutaway) {
            translate([0, -200, -20]) cube([220, 420, 320]);
        }
    }
}

// Render Full Assembly (set cutaway = true for internal cross-section)
cpc_h01_helmet(cutaway = false);
