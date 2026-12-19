# Index sliding rulers

| Range | Closed size | SolidCraft | Print separately |
|---|---|---|---|
| 0–100 mm | 149 × 32 × 8 mm | [100](index_100.sc) | [Rule](index_100_Rule.stl) + [Slide](index_100_Slide.stl) |
| 0–150 mm | 199 × 32 × 8 mm | [150](index_150.sc) | [Rule](index_150_Rule.stl) + [Slide](index_150_Slide.stl) |

![100 mm](index_100.png)
![150 mm](index_150.png)

Both show a 20 mm gap (Opening parameter). The fixed scale starts 36 mm from the rounded end. Measure from the engraved zero, not the rounded end. The square end marks 10 or 15 cm. Read jaw separation at the center of the moving index. Each small division is 1 mm.

1. Both sliders use the **four-notch profile** (0.05 mm nominal clearance per side, original shoulder height). It fit well in the short track printed with a 0.6 mm nozzle; five notches was too tight. To check your setup, use the track from the [original fit test](../slide_150/fit_test.stl) with the four-notch tongue from [samples 3–5](fit_3_to_5.stl). The original test tongue is looser than the production sliders.
2. Import the matching STLs independently, drop each flat on the bed and arrange side by side, markings up. Use the same settings as the successful fit test, without supports. Check the scale in slicer preview. Keep seams off mating surfaces.
3. STL has no color. Paint the recessed index yellow and the scale dark; wipe excess off and let dry. Insert the narrow tail into the square end. Check zero and compare against a known dimension. Full-length fit and accuracy still need checking.
4. At rated travel 33 mm of tongue remains engaged. There is no end stop; pull farther to remove the slide.
