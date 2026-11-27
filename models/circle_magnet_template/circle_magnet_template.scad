// ============================================================================
//  CIRCLE + MAGNET TEMPLATE
// ----------------------------------------------------------------------------
//  A plate with a set of recesses.  Every recess has a magnet hole in the
//  centre and the size engraved underneath it.
//
//  The recesses can be circles or rectangles (see pocket_shape).
//  Each recess also has a small keyhole tab on its top edge.
//  The label sits below the magnet: inside the pocket when it fits, otherwise
//  engraved into the plate just outside the pocket.
//
//  (The little hexagonal honeycomb decorations from the reference picture are
//   not included.)
//
//  HOW TO USE
//    1. Open this file in OpenSCAD.
//    2. Change the numbers in the sections below.
//    3. Press F6 (Render).
//    4. File -> Export -> Export as STL.
//
//  Everything is parametric: change the list of sizes, the magnet size, the
//  plate thickness, ... and re-render.
// ============================================================================


/* [1. Pocket sizes] */
// Pocket sizes in mm.  The value is also used as the printed label.
// For circles this is the diameter; for rectangles it is the width.
// Add, remove or reorder entries freely.  Put a single value here if you
// want a plate with just one pocket.
sizes = [50, 40, 32, 28.5, 25];

// Number of columns in the grid.  0 = automatic (roughly square).
columns = 0;

// Extra size added to every pocket (print clearance).
clearance = 0.6;

/* [2. Pocket shape] */
// Pocket outline: "circle" or "rect".
pocket_shape = "circle";

// For rectangular pockets: height / width.
// 1 = square, 0.5 = half as tall as wide, 2 = twice as tall as wide.
rect_aspect = 1;

// Corner radius of rectangular pockets (0 = sharp corners).
rect_corner = 0;

// Depth of the recess.
pocket_depth = 2.5;

// Chamfer on the top edge of the recess (0 = square edge).
pocket_chamfer = 0.6;

// Diameter of the keyhole tab.  Its centre sits on the pocket rim.
keyhole_dia = 8;

// How far the tab centre is pushed outwards from the rim (0 = flush).
keyhole_offset = 0;

/* [3. Magnet hole] */
// Magnet diameter (default 5 mm).
magnet_dia = 5;

// Extra clearance so the magnet drops in easily.
magnet_clearance = 0.2;

// Depth of the magnet pocket, measured from the pocket floor (default 2 mm).
magnet_depth = 2;

// true = cut the magnet hole all the way through the plate.
magnet_through = false;

/* [4. Label] */
// Text height.  0 = automatic (scales with the pocket).
label_size = 0;

// Upper limit for the automatic text height.
label_max = 14;

// Where the label goes:
//   "auto"    = inside the pocket when there is room, otherwise outside
//   "inside"  = engraved in the pocket floor (text shrinks to fit)
//   "outside" = engraved in the plate surface, just below the pocket
label_place = "auto";

// Vertical distance from the pocket centre to the label centre.
// 0 = automatic.  Positive values move the label towards the bottom.
label_offset = 0;

// Smallest text height worth placing inside a pocket.  If the automatic
// label would end up smaller than this, "auto" puts it outside instead.
label_min = 4;

// Gap between the label and the magnet hole / the pocket rim.
label_gap = 1.5;

// Engraving depth.
label_depth = 0.7;

// Font.  "DejaVu Sans" is available on almost every Linux system.
label_font = "DejaVu Sans:style=Bold";

/* [5. Plate] */
// Nominal plate thickness (it grows automatically if the pockets need it).
plate_thickness = 6;

// Chamfer around the top edge of the plate (0 = square edge).
plate_chamfer = 0.6;

// Gap between neighbouring pockets.
spacing = 4;

// Border between the pockets and the plate edge.
margin = 4;

// Corner radius of the plate.
corner_radius = 4;

/* [Hidden] */
$fn = 128;


// ============================================================================
//  Helpers
// ============================================================================

function max_list(v, i = 0) =
    i >= len(v) - 1 ? v[i] : max(v[i], max_list(v, i + 1));

function min_list(v, i = 0) =
    i >= len(v) - 1 ? v[i] : min(v[i], min_list(v, i + 1));

// Full pocket width and height, including clearance.
// Circles: both equal the diameter.  Rectangles: width is `d`, height is
// `d * rect_aspect`.
function pw(d) = d + clearance;
function ph(d) = (pocket_shape == "rect" ? d * rect_aspect : d) + clearance;

function magnet_r() = magnet_dia / 2 + magnet_clearance / 2;

// Largest text height that still fits between the magnet hole and the
// bottom rim of the pocket.
function fit_size(d) = ph(d) / 2 - magnet_r() - 2 * label_gap;

// Requested text height: the explicit value, or an automatic one.
function wanted_size(d) = label_size > 0 ? label_size : max(2, min(label_max, 0.34 * d));

// Is there room for a comfortably sized label inside the pocket?
function can_fit(d) = fit_size(d) >= label_min;

// Is the label engraved in the pocket floor (true) or on the plate (false)?
function label_inside(d) =
    label_place == "inside"  ? true :
    label_place == "outside" ? false :
                               can_fit(d);

// Text height that is actually used.  Inside the pocket the text is clamped
// so it cannot run into the magnet hole or the rim.
function label_size_of(d) =
    label_inside(d) ? min(wanted_size(d), max(2, fit_size(d))) : wanted_size(d);

// Distance from the pocket centre to the label centre (positive = below).
function label_offset_of(d) =
    label_offset > 0
        ? label_offset
        : (label_inside(d)
              ? ph(d) / 2 - label_gap - label_size_of(d) / 2
              : ph(d) / 2 + label_gap + label_size_of(d) / 2);

// How far the label reaches below the pocket rim (0 when it is inside).
function label_extra_below(d) =
    label_inside(d) ? 0
                    : max(0, label_offset_of(d) + label_size_of(d) / 2 - ph(d) / 2);


// ============================================================================
//  Layout
// ============================================================================

n    = len(sizes);
cols = columns > 0 ? columns : ceil(sqrt(n));
rows = ceil(n / cols);

// Size of one grid cell.  Horizontally the cell must fit the biggest pocket.
// Vertically it must fit the pocket plus its keyhole tab above and any label
// that hangs below it, so the cell is usually taller than it is wide.
cell_w = max_list([for (i = [0 : n - 1]) pw(sizes[i])]) + spacing;
cell_h = max_list([for (i = [0 : n - 1])
                       ph(sizes[i]) + keyhole_dia / 2
                       + label_extra_below(sizes[i])]) + spacing;

// Raw grid position of pocket i (row 0 on top, filling left to right).
function gx(i) = (i % cols) * cell_w;
function gy(i) = -floor(i / cols) * cell_h;

// Actual bounding box of all pockets, including the keyhole tabs and any
// label that sits outside its pocket.
x_lo = min_list([for (i = [0 : n - 1]) gx(i) - pw(sizes[i]) / 2]);
x_hi = max_list([for (i = [0 : n - 1]) gx(i) + pw(sizes[i]) / 2]);
y_lo = min_list([for (i = [0 : n - 1])
                     gy(i) - ph(sizes[i]) / 2 - label_extra_below(sizes[i])]);
y_hi = max_list([for (i = [0 : n - 1])
                     gy(i) + ph(sizes[i]) / 2 + keyhole_offset + keyhole_dia / 2]);

// Plate is the bounding box plus a margin on every side.
plate_w = (x_hi - x_lo) + 2 * margin;
plate_d = (y_hi - y_lo) + 2 * margin;

// Plate must be thick enough for the pocket plus the magnet pocket.
min_thick = pocket_depth + (magnet_through ? 1 : magnet_depth + 1);
plate_z   = max(plate_thickness, min_thick);

// Height of the pocket floor.
floor_z = plate_z - pocket_depth;

// Centre of pocket i, shifted so the whole layout is centred on the origin.
function px(i) = gx(i) - (x_lo + x_hi) / 2;
function py(i) = gy(i) - (y_lo + y_hi) / 2;


// ============================================================================
//  Modules
// ============================================================================

module rounded_rect(w, d, r) {
    rr = min(r, min(w, d) / 2 - 0.01);
    hull() {
        for (x = [-w / 2 + rr, w / 2 - rr])
            for (y = [-d / 2 + rr, d / 2 - rr])
                translate([x, y]) circle(r = rr);
    }
}

// 2D outline of a pocket.
//   shape = "circle" or "rect"
//   w = diameter (circle) or width (rect)
//   h = height (rect only)
//   corner = corner radius (rect only)
module pocket_2d(shape, w, h, corner) {
    if (shape == "rect") {
        rr = min(corner, min(w, h) / 2 - 0.01);
        if (rr > 0) rounded_rect(w, h, rr);
        else        square([w, h], center = true);
    } else {
        circle(d = w);
    }
}

// Prism with a chamfer on its top edge (used to cut the pockets).
// The chamfer is approximated with thin, overlapping extrusions.  This is
// much more robust than a hull of paper-thin slabs, which tends to leave
// coincident faces in the exported mesh.
module pocket_prism(shape, w, h, corner, ht, ch) {
    c  = max(0, min(ch, ht - 0.05));
    n  = 8;                       // chamfer steps
    st = c / n;                   // height of one step

    linear_extrude(ht - c) pocket_2d(shape, w, h, corner);

    if (c > 0)
        for (i = [0 : n - 1])
            translate([0, 0, ht - c + i * st])
                linear_extrude(st + 0.01)
                    offset(delta = (i + 1) * st) pocket_2d(shape, w, h, corner);

    // overshoot above the plate surface so the opening is cut cleanly
    translate([0, 0, ht - 0.01]) linear_extrude(1.5)
        offset(delta = c) pocket_2d(shape, w, h, corner);
}

// Plate with a chamfer around its top edge.  Built by hulling a full-height
// prism with a shorter, inset prism on top.  Both parts are solid (no paper
// thin slabs), which keeps the exported mesh free of coincident faces.
module plate(w, d, h, r, ch) {
    if (ch > 0) {
        hull() {
            linear_extrude(h - ch) rounded_rect(w, d, r);
            translate([0, 0, h - ch])
                linear_extrude(ch) offset(delta = -ch) rounded_rect(w, d, r);
        }
    } else {
        linear_extrude(h) rounded_rect(w, d, r);
    }
}


// ============================================================================
//  Model
// ============================================================================

difference() {
    plate(plate_w, plate_d, plate_z, corner_radius, plate_chamfer);

    for (i = [0 : n - 1]) {
        d = sizes[i];
        x = px(i);
        y = py(i);

        // --- recess -------------------------------------------------------
        translate([x, y, floor_z])
            pocket_prism(pocket_shape, pw(d), ph(d), rect_corner,
                         pocket_depth, pocket_chamfer);

        // --- keyhole tab (always a round bump) ----------------------------
        translate([x, y + ph(d) / 2 + keyhole_offset, floor_z])
            pocket_prism("circle", keyhole_dia, keyhole_dia, 0,
                         pocket_depth, pocket_chamfer);

        // --- magnet hole (concentric with the pocket) ----------------------
        if (magnet_through)
            translate([x, y, -1]) cylinder(r = magnet_r(), h = plate_z + 2);
        else
            translate([x, y, floor_z - magnet_depth])
                cylinder(r = magnet_r(), h = magnet_depth + 0.5);

        // --- engraved label (below the magnet) -----------------------------
        ls = label_size_of(d);
        lo = label_offset_of(d);
        lz = label_inside(d) ? floor_z : plate_z;
        translate([x, y - lo, lz - label_depth])
            linear_extrude(label_depth)
                text(str(d), size = ls, halign = "center", valign = "center",
                     font = label_font);
    }
}
