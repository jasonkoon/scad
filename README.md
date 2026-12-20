# scad

A collection of parametric [OpenSCAD](https://openscad.org/) models for 3D printing.

## Layout

Each model lives in its own folder under `models/`, with its `.scad` (or SolidCraft `.sc`) source and a README describing the part and its parameters.

| Model | Description |
| --- | --- |
| [frother_stand](models/frother_stand) | Upright milk frother stand with removable drip tray and charging cable guide |
| [circle_magnet_template](models/circle_magnet_template) | Plate with magnet recesses and engraved size labels |
| [exhaust_adapter](models/exhaust_adapter) | Exhaust hose to fan duct adapter |
| [base_filler](models/base_filler) | Ring filling the gap between 65 mm and 95 mm openings |
| [cat_door_frame](models/cat_door_frame) | Cat door frame with tunnel |
| [g6_360_umbrella](models/g6_360_umbrella) | Rain umbrella for surface-mounted UniFi G6 Pro 360 camera |

## Usage

Open a `.scad` file in OpenSCAD, or export from the command line:

```sh
openscad -o out.stl models/<name>/<name>.scad
```
