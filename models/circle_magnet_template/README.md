# Circle magnet template

A plate with a grid of recesses, each holding a magnet in its centre with the pocket size engraved below it. Useful as a sorting/measuring template for magnets, screws, drills, etc. All units are mm.

- **Pockets:** circles or rectangles (`pocket_shape`), 2.5 mm deep with a 0.6 mm chamfer, plus a small keyhole tab on the top edge.
- **Magnets:** 5 mm diameter, 2 mm deep pockets by default (`magnet_dia`, `magnet_depth`, `magnet_clearance`); can be cut through the plate (`magnet_through`).
- **Labels:** engraved size text, placed inside the pocket when it fits and just outside it otherwise (`label_place`).
- **Plate:** 6 mm nominal thickness, grows automatically if the pockets need more; 4 mm spacing and margin, 4 mm corner radius.

The default `sizes` list (`[50, 40, 32, 28.5, 25]`) is laid out in a roughly square grid; set `columns` for a fixed layout.

All parameters are grouped into OpenSCAD Customizer sections (`[1. Pocket sizes]` … `[5. Plate]`) at the top of `circle_magnet_template.scad`.

## Export

```sh
openscad -o circle_magnet_template.stl circle_magnet_template.scad
```
