# Index sliding rulers

| Range | Closed size | SolidCraft | Print separately |
|---|---|---|---|
| 0–100 mm | 149 × 32 × 8 mm | [100](index_100.sc) | [Rule](index_100_Rule.stl) + [Slide](index_100_Slide.stl) |
| 0–150 mm | 199 × 32 × 8 mm | [150](index_150.sc) | [Rule](index_150_Rule.stl) + [Slide](index_150_Slide.stl) |

![100 mm](index_100.png)
![150 mm](index_150.png)

Both show a 20 mm gap (Opening parameter). The fixed scale starts 36 mm from the rounded end. Measure from the engraved zero, not the rounded end. The square end marks 10 or 15 cm. Read jaw separation at the center of the moving index. Each small division is 1 mm.

1. Try the [shared fit test](../slide_150/fit_test.stl) first. Same dovetail cross section, 0.25 mm nominal clearance per side. If loose, print [two snug test tongues](snug_test.stl) with the same settings and reuse the original track. One groove = 0.20 mm per side, two grooves = 0.15 mm. These test lateral clearance; the full sliders are still 0.25 mm per side. If two grooves is loose, try [samples 3–5](fit_3_to_5.stl) in the same track. Three grooves = 0.10 mm per side, four = 0.05 mm. Five matches three but raises the dovetail shoulders by 0.40 mm to reduce nominal vertical travel from 0.55 to 0.15 mm. Compare three and five first; don't force a binding slider.
2. Import the matching STLs independently, drop each flat on the bed and arrange side by side, markings up. Try PLA, 0.4 mm nozzle, 0.16 mm layers, 4 walls, 25% infill, no supports. Check the scale in slicer preview. Keep seams off mating surfaces.
3. STL has no color. Paint the recessed index yellow and the scale dark; wipe excess off and let dry. Insert the narrow tail into the square end. Check zero and compare against a known dimension. Fit and accuracy have not been tested in print.
4. At rated travel 33 mm of tongue remains engaged. There is no end stop; pull farther to remove the slide.
