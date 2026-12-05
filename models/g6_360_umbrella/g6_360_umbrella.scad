// Rain umbrella / weather shield for Ubiquiti UniFi G6 Pro 360 (UVC-G6-Pro-360)
// Mounted pointing straight down under a deck or soffit (surface mount).
// Units: mm
//
// Print orientation: upside-down as modeled (flat deck-mating face on z = 0).
// 100% support-free: all slopes are 45 deg, grooves and countersinks face up.

$fn = 180;

// --- Camera reference dimensions (UVC-G6-Pro-360) ---
camera_d = 147.0;          // Camera outer diameter
camera_h = 65.5;           // Camera total height (base to bottom of glass dome)

// --- Umbrella geometry ---
outer_d = 260.0;           // Outer drip-edge diameter (56.5 mm overhang past camera)
flat_top_d = 200.0;        // Flat deck-contact diameter (sits flat on build plate)
hub_d = 156.0;             // Flat underside seat diameter for camera & stock mount
hub_h = 10.0;              // Central hub thickness
roof_t = 4.2;              // Roof thickness outside the hub
skirt_angle = 45.0;        // Slope angle from horizontal (45 deg = support-free)
skirt_wall_h = 5.0;        // Horizontal wall thickness of skirt (~3.54 mm normal)
drip_lip_h = 5.0;          // Vertical drip lip extension below skirt
drip_edge_w = 1.2;         // Flat width at tip of sharp drip edge
drip_groove_w = 2.6;       // Inner drip-break groove width
drip_groove_d = 4.0;       // Inner drip-break groove depth from drip tip

// --- Mounting & cable features ---
cable_hole_d = 26.0;       // Center Ethernet pass-through (fits RJ45 + boot)
side_cable_channel = true; // Recessed underside channel for side cable entry
side_channel_w = 10.0;     // Side cable channel width
side_channel_d = 6.5;      // Side cable channel depth (from hub underside)

slot_count = 4;            // Radial slots for stock mounting plate screws
slot_r_inner = 28.0;       // Inner radius of radial slots
slot_r_outer = 56.0;       // Outer radius of radial slots
slot_w = 5.2;              // Slot width (#8 / #10 / M4 / M5 wood screws)

mount_hole_count = 4;      // Independent countersunk deck-mount holes
mount_hole_r = 66.0;       // Bolt circle radius (between slots and hub edge)
mount_hole_d = 5.2;        // Screw clearance diameter
mount_csk_d = 10.0;        // 90-deg countersink diameter on hub underside

// --- Silicone / gasket grooves on deck-mating face (z = 0) ---
gasket_groove_d = 1.5;     // Groove depth
inner_groove_r = 17.5;     // Around center cable hole
inner_groove_w = 2.8;
outer_groove_r = 73.0;     // Outside all screws, inside hub edge
outer_groove_w = 3.0;

// --- Stiffening ribs ---
rib_count = 8;             // Radial ribs inside canopy cavity
rib_t = 3.0;               // Rib thickness

// --- Preview helpers (set both false before exporting STL) ---
show_camera_preview = false;
show_cross_section = false;

// --- Derived dimensions ---
r_cable = cable_hole_d / 2;
r_hub = hub_d / 2;
r_flat = flat_top_d / 2;
r_outer = outer_d / 2;
skirt_run = r_outer - r_flat;
skirt_rise = skirt_run * tan(skirt_angle);
total_h = skirt_rise + drip_lip_h;
hub_chamfer = hub_h - roof_t;
r_inner_skirt_top = r_outer - skirt_wall_h;
r_inner_skirt_bot = r_inner_skirt_top - (skirt_rise - roof_t) / tan(skirt_angle);
side_channel_angle = 22.5;

assert(r_outer > r_flat, "outer_d must be larger than flat_top_d");
assert(r_flat > r_hub + hub_chamfer, "flat_top_d must clear hub and chamfer");
assert(r_hub > camera_d / 2, "hub_d must exceed camera_d");
assert(r_inner_skirt_bot >= r_hub + hub_chamfer,
       "Inner skirt wall overlaps hub chamfer; increase flat_top_d or reduce hub_h");
assert(hub_h - side_channel_d >= 3.0,
       "Insufficient roof thickness above side cable channel");

module main_shell() {
    r_drip_inner = r_outer - drip_edge_w - 1.2;
    r_groove_in = r_outer - skirt_wall_h;
    z_groove_bot = total_h - drip_groove_d;

    rotate_extrude(convexity = 10)
        polygon(points = [
            [r_cable, 0],
            [r_flat, 0],
            [r_outer, skirt_rise],
            [r_outer, total_h],
            [r_outer - drip_edge_w, total_h],
            [r_drip_inner, z_groove_bot],
            [r_groove_in, z_groove_bot],
            [r_groove_in, skirt_rise],
            [r_inner_skirt_bot, roof_t],
            [r_hub + hub_chamfer, roof_t],
            [r_hub, hub_h],
            [r_cable, hub_h]
        ]);
}

module gasket_groove(r_mid, width, depth) {
    rotate_extrude(convexity = 4)
        translate([r_mid - width / 2, -0.05])
            square([width, depth + 0.05]);
}

module radial_slot(r0, r1, w) {
    hull() {
        translate([r0, 0, -0.5]) cylinder(d = w, h = hub_h + 1.0, $fn = 36);
        translate([r1, 0, -0.5]) cylinder(d = w, h = hub_h + 1.0, $fn = 36);
    }
}

module countersunk_hole() {
    csk_h = (mount_csk_d - mount_hole_d) / 2;
    translate([mount_hole_r, 0, -0.5])
        cylinder(d = mount_hole_d, h = hub_h + 1.0, $fn = 36);
    translate([mount_hole_r, 0, hub_h - csk_h])
        cylinder(d1 = mount_hole_d, d2 = mount_csk_d + 0.4, h = csk_h + 0.2, $fn = 48);
}

module stiffening_ribs() {
    // Ribs sit inside the cavity between hub chamfer and inner skirt wall.
    // Embedded 0.5-0.8 mm into shell walls for clean manifold union.
    r0 = r_hub - 0.5;
    r_bot = r_inner_skirt_bot + 0.8;
    r_top = r_inner_skirt_top + 0.8;
    z_top = skirt_rise - 0.5;
    for (i = [0 : rib_count - 1]) {
        ang = 22.5 + i * (360 / rib_count);
        if (!(side_cable_channel && abs(ang - side_channel_angle) < 1)) {
            rotate([0, 0, ang])
                rotate([90, 0, 0])
                    linear_extrude(height = rib_t, center = true)
                        polygon(points = [
                            [r0, roof_t - 0.5],
                            [r_bot, roof_t - 0.5],
                            [r_top, z_top],
                            [r_inner_skirt_top - 4.0, z_top],
                            [r0, hub_h - 0.5]
                        ]);
        }
    }
}

module umbrella() {
    difference() {
        union() {
            main_shell();
            stiffening_ribs();
        }

        // Top silicone gasket grooves (z = 0 face)
        gasket_groove(inner_groove_r, inner_groove_w, gasket_groove_d);
        gasket_groove(outer_groove_r, outer_groove_w, gasket_groove_d);

        // Universal radial mounting slots for stock Ubiquiti plate screws
        for (i = [0 : slot_count - 1]) {
            rotate([0, 0, i * (360 / slot_count)])
                radial_slot(slot_r_inner, slot_r_outer, slot_w);
        }

        // Independent countersunk deck-mounting holes
        for (i = [0 : mount_hole_count - 1]) {
            rotate([0, 0, 45 + i * (360 / mount_hole_count)])
                countersunk_hole();
        }

        // Optional underside cable routing channel (sheltered under canopy)
        if (side_cable_channel) {
            rotate([0, 0, side_channel_angle])
                translate([r_cable - 1.0, -side_channel_w / 2, hub_h - side_channel_d])
                    cube([r_hub + hub_chamfer - r_cable + 4.0, side_channel_w, side_channel_d + 1.0]);
        }
    }
}

module camera_ghost() {
    // Approximate silhouette of UniFi G6 Pro 360 (147 x 65.5 mm) in print orientation
    // Base sits at z = hub_h; lens dome extends to z = hub_h + camera_h.
    %color("steelblue", 0.35) {
        translate([0, 0, hub_h])
            cylinder(d = camera_d, h = 42.0);
        translate([0, 0, hub_h + 42.0])
            cylinder(d1 = camera_d, d2 = 96.0, h = 8.0);
        translate([0, 0, hub_h + 50.0])
            scale([1, 1, 15.5 / 44.0])
                sphere(r = 44.0);
    }
    // Approximate 180-deg lens horizon plane (red translucent disc)
    %color("red", 0.2)
        translate([0, 0, hub_h + 50.0])
            cylinder(d = outer_d + 40, h = 0.6);
}

if (show_cross_section) {
    difference() {
        umbrella();
        translate([-outer_d, 0, -5])
            cube([outer_d * 2, outer_d, total_h + 20]);
    }
} else {
    umbrella();
}

if (show_camera_preview) {
    camera_ghost();
}
