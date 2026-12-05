# UniFi G6 Pro 360 Rain Umbrella

Parametric rain shield / umbrella for a surface-mounted Ubiquiti UniFi G6 Pro 360 (`UVC-G6-Pro-360`, 147 mm diameter x 65.5 mm tall) pointing straight down under a deck or soffit. All units are mm.

## Design highlights

- **260 mm outer diameter** (56.5 mm radial overhang past the 147 mm camera on all sides), with a 45 deg sloped skirt that sheds rain falling through deck board gaps.
- **Zero 180 deg FOV / IR obstruction:** the outer drip edge sits 35 mm below the deck, leaving ~20 mm of vertical clearance above the camera's 180 deg lens horizon plane (~55-60 mm below the deck) so nothing enters the fisheye image or reflects the 4-zone Smart IR LEDs.
- **Sharp drip lip + drip-break groove:** a 5 mm vertical outer skirt tapering to a 1.2 mm drip edge with a 4 mm deep inner groove breaks surface tension so water drops cleanly off the rim instead of creeping back inward.
- **Sandwich mounting:** a flat 156 mm x 10 mm central hub accepts the stock Ubiquiti surface mounting plate.
  - **4 universal radial slots** (`r = 28-56 mm`, `5.2 mm` wide) let you run slightly longer wood screws straight through the stock plate and umbrella hub into the deck.
  - **4 countersunk holes** (`r = 66 mm`, flush on the underside) let you fasten the umbrella to the deck independently first.
- **Cable routing:** 26 mm center Ethernet pass-through (fits RJ45 + weatherproof boot), plus an optional sheltered underside side-entry channel (`side_cable_channel = true`).
- **Silicone gasket grooves:** two recessed grooves on the top deck-mating face (`r = 17.5 mm` and `r = 73 mm`) hold a bead of exterior silicone caulk to seal against water dripping through deck board gaps.
- **100% support-free:** modeled upside-down (`z = 0` is the flat 200 mm deck-mating face) with all slopes at 45 deg and 7-8 internal radial stiffening ribs.

## Print recommendations

- **Material:** ASA (best UV/weather resistance) or PETG. Avoid PLA outdoors.
- **Orientation:** Flat deck-mating face down on the build plate (as exported).
- **Supports:** None required.
- **Walls / Infill:** 4 perimeters, 25% gyroid infill, 0.2 mm layer height.

## Installation

1. Run a bead of clear exterior silicone caulk into both grooves on the flat top face.
2. Route the Ethernet cable through the center hole (or along the underside side channel).
3. Screw the umbrella to the underside of the deck (using the 4 countersunk holes and/or longer wood screws through the stock Ubiquiti mounting plate and radial slots).
4. Twist-lock the G6 Pro 360 onto its stock mounting plate.

## Export

```sh
openscad -o g6_360_umbrella.stl g6_360_umbrella.scad
```

Set `show_camera_preview = true` or `show_cross_section = true` in OpenSCAD to inspect camera fit and 180 deg FOV clearance before exporting (leave both `false` for STL export).
