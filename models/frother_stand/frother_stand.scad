// Countertop frother stand, mm. Front is -Y. Parts print as exported.
part = "assembly"; // [assembly,stand,cradle,tray]
handle_d = 30;
whisk_length = 147; // silver shoulder to lowest wire
seat_z = 165;
base_w = 80;
base_depth = 100;
// Estimated from photo: check the cradle first.
throat_d = 22;
slot_w = 19;
cup_h = 29;
peg_clearance = 0.25; // per side
tray_d = 62;
cable_d = 4.5;

$fn = 96;
e = 0.02;
base_h = 8;
recess = 2;
tray_floor = 2;
post_y = 40;
shelf = 4;
post_h = seat_z - shelf;
outer_r = handle_d/2 + 5;
assert(slot_w < throat_d && throat_d < handle_d);
assert(seat_z - whisk_length > base_h - recess + tray_floor);
assert(tray_d/2 + 0.5 < post_y - 8 && tray_d + 6 < base_w);
assert(base_depth/2 + 4 >= post_y + 8);

module rounded(w,d,r,h) {
    linear_extrude(h) offset(r=r) square([w-2*r,d-2*r],center=true);
}

module peg(c,h) {
    translate([0,post_y,0]) rounded(20+2*c,10+2*c,2+c,h);
}

module stand() {
    difference() {
        translate([0,4,0]) rounded(base_w,base_depth,22,base_h);
        translate([0,0,base_h-recess]) cylinder(d=tray_d+1,h=recess+e);
    }
    // Flare sideways at the foot without intruding into the tray pocket.
    translate([0,post_y,0]) hull() {
        translate([0,0,base_h-e]) rounded(48,16,6,1);
        translate([0,0,35]) rounded(30,16,5,1);
        translate([0,0,post_h-1]) rounded(29,16,4,1);
    }
    translate([0,0,post_h-e]) peg(0,24+e);
}

module tray() {
    difference() {
        cylinder(d=tray_d,h=10);
        translate([0,0,tray_floor]) cylinder(d1=tray_d-7,d2=tray_d-4,h=8+e);
    }
}

module cradle() {
    difference() {
        union() {
            hull() {
                cylinder(r=outer_r,h=cup_h);
                translate([0,post_y,0]) rounded(29,18,4,cup_h);
            }
            translate([15,post_y,0]) cylinder(d=cable_d+6,h=cup_h);
        }
        translate([0,0,-e]) peg(peg_clearance,cup_h+2*e);
        // Open cable guide: slide the cord in sideways, not the plug.
        translate([15,post_y,-e]) {
            cylinder(d=cable_d+1,h=cup_h+2*e);
            translate([-cable_d/2,0,0]) cube([cable_d,10,cup_h+2*e]);
        }
        translate([0,0,-e]) cylinder(d=throat_d,h=shelf+2*e);
        translate([0,0,shelf]) cylinder(d1=handle_d-2,d2=handle_d+2,h=cup_h-shelf+e);
        translate([-slot_w/2,-outer_r-e,-e]) cube([slot_w,outer_r+e,cup_h+2*e]);
    }
}

if (part == "assembly") {
    color("MidnightBlue") stand();
    color("LightSteelBlue") translate([0,0,base_h-recess]) tray();
    color("MidnightBlue") translate([0,0,post_h]) cradle();
} else if (part == "stand") stand();
else if (part == "tray") tray();
else if (part == "cradle") cradle();
else assert(false,"Unknown part");
