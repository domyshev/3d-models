# MagSafe Holder v0.3

## Release v0.3.5

[Download 3MF](https://github.com/domyshev/3d-models/releases/download/v0.3.5/magsafe_holder_v0.3_a1_mini.3mf)
· [Download complete ZIP](https://github.com/domyshev/3d-models/releases/download/v0.3.5/magsafe_holder_v0.3.5.zip)
· [Assembly instructions](#assembly-instructions)

**Validation:** Earlier prototypes and components have been printed.
The exact v0.3.5 pink PETG project was sliced, but the full set has not been
printed, assembled and load-tested from this file.

Version 0.3.5 restores the October 19 limited-texture support, with smooth
upper ears and a flat, untrimmed sole. The only included Bambu project uses
pink PETG and places the upright support at 90 degrees on the plate.
OpenSCAD opens in assembly view by default. Previous assets remain at
[v0.3.4](https://github.com/domyshev/3d-models/releases/tag/v0.3.4).

Version 0.3 has one design, named simply **MagSafe Holder v0.3**. There is no
Compact or Full-Height selection for this version. This self-contained snapshot
combines the latest direct-base support, indexed MagSafe ring, integral rounded
legs, and textured clamp fasteners.

The Full-Height and Compact artifacts of v0.2 remain available as historical
releases; they are not alternative configurations of v0.3.

The support has four integral M12 attachment studs and a closed flat bottom:
there is no M6 leveling socket or leveling screw in this set. The separate
crosspiece, sleeve connectors and rectangular end blocks are no longer needed.
The feet are rotationally symmetric, with an 8 mm cylindrical contact band and
a textured domed end. The long leg extends only the smooth root of the short
leg; both ends have identical dimensions.
Both leg lengths belong to the same holder: two long legs run along X and two
short legs along Y. They are not different stand-height variants.

## Printed prototype

Real photographs of the printed holder. Backgrounds and lighting have been
retouched with AI assistance.

| 1 · Front-left | 2 · Front-right |
| --- | --- |
| ![Printed holder, front-left](images/photos/stand-front-left.png) | ![Printed holder, front-right](images/photos/stand-front-right.png) |

| 3 · Back-right | 4 · Back-left |
| --- | --- |
| ![Printed holder, back-right](images/photos/stand-back-right.png) | ![Printed holder, back-left](images/photos/stand-back-left.png) |

## MagSafe compatibility — check before printing

The retaining ring was physically tested with the original Apple MagSafe
Charger shown below. Direct caliper measurements of this specific unit:

- **Outside diameter: 56 mm.**
- **Gray rim thickness: 5.5 mm.**
- **Maximum overall thickness, including the white charging face: 5.7 mm.**

The 5.7 mm value is the total thickness, not the height of the white protrusion.
These values do not establish compatibility with every Apple revision. Compare
your charger before printing; other revisions and third-party chargers have
not been confirmed to fit. Compatibility refers to the charging puck, not to
a particular iPhone model.

| 1 · Front | 2 · Back |
| --- | --- |
| ![MagSafe front, outside diameter 56 mm](images/compatibility/charger-front-diameter.png) | ![MagSafe back, outside diameter 56 mm](images/compatibility/charger-back-diameter.png) |

![3 · Side: 5.5 mm gray rim thickness; 5.7 mm maximum overall thickness](images/compatibility/charger-side-thickness.png)

Photos retouched with AI assistance to remove fingers and harsh shadows.
Dimension labels reproduce the author's caliper measurements; these are
illustrative photographs, not scale drawings. No CAD geometry or fit parameters
have been changed based on these documentation measurements.

## Assembly views

CAD renders, not photographs. Identical parts share a pastel color; different
component types use different colors. These PNGs are also included separately
in the release files.

| Front | Back |
| --- | --- |
| ![Pastel assembly, front](images/assembly/front.png) | ![Pastel assembly, back](images/assembly/back.png) |

| Front-left | Back-right |
| --- | --- |
| ![Pastel assembly, front-left](images/assembly/front-left.png) | ![Pastel assembly, back-right](images/assembly/back-right.png) |

## Assembly instructions

Prepare one ring, one support, two long legs (`leg_x`), two short legs
(`leg_y`), one M12 bolt, and one M12 nut. Remove supports and brim carefully;
clear the sockets, bolt holes, and indexing teeth. Do not force a thread that
binds or use a power driver.

1. Identify the two opposing stud pairs on the support. In the assembly source,
   the long legs attach along X, at the faces 11.5 mm from the center; the short
   legs attach along Y, at the faces 15 mm from the center. Use the
   [colored assembly views](#assembly-views) to confirm the layout.
2. Screw the two long legs onto their opposing studs and the two short legs
   onto the other pair. Tighten by hand without overtightening the PLA threads.
3. With the ring still loose, fit the compatible MagSafe charger into its seat.
   Keep the white charging face toward the phone and route the cable through
   the ring opening without pinching it. Do not force an oversized charger.
4. Place the ring's arms between the support's upper fork arms. Align the pivot
   holes and opposing indexing teeth. Pass the M12 bolt through the joint and
   start the nut by hand on the other side.
5. Set the phone angle, seat the indexing teeth together, and gently tighten
   the bolt and nut until the joint holds. Do not use the fastener to force
   misaligned teeth into place or bend the fork arms.
6. Place the holder on a level table. Check all four feet, thread seating,
   charger retention, cable clearance, and angle locking before adding a phone.
   The support reaches the nominal table plane and is not adjustable. If the
   holder rocks or a joint moves, resolve that before use.

## Final-profile validation checklist

This checklist is pending, not a record of completed tests. Existing prototype
tests do not validate the exact pink PETG profile.

- [ ] Print all eight pieces from the published 3MF without changing its
  settings. Record printer, filament, and any profile changes.
- [ ] Confirm bed adhesion with the saved 65 degrees C textured-PEI setting.
- [ ] Check clean, continuous fork walls and teeth, and remove supports without
  breaking the ears or studs.
- [ ] Check every threaded joint and complete the assembly above.
- [ ] Confirm stability, charger retention when removing the phone, and joint
  holding during normal use. Inspect stud roots for cracks or layer separation.
- [ ] Record the outcome before describing the exact 3MF as print-tested.

## Files and views

- [OpenSCAD source](src/magsafe_holder.scad), including its pinned thread library.
- [Individual STL files](stl/): six unique components; duplicate both leg files.
- [Bambu Studio project](bambu/magsafe_holder_v0.3_a1_mini.3mf): all eight pieces
  are independently movable objects, arranged for an A1 mini.
The OpenSCAD assembly, individual support STL and pink PETG project all
use the October 19 limited-texture support. Its sole is 4 mm lower than the
v0.3.4 support and reaches the nominal table plane. It has no M6 socket.

### How to see the assembled holder

The view switch is in the **SCAD source**, not in an STL file. An STL contains
fixed geometry and has no switch between separate parts and an assembled model.

1. Open [src/magsafe_holder.scad](src/magsafe_holder.scad) in OpenSCAD.
   The default is `part = "assembly";`.
2. Press **F5** (Preview) to see the complete assembled holder. Depending on
   your keyboard, use **Fn+F5**, or choose **Design > Preview** from the menu.
3. To show the separated, labeled parts, set `part = "layout";` and
   preview again. `show_labels` affects only this presentation layout.

There is currently no supplied STL of the whole assembled holder. To create
one for viewing, keep `part = "assembly";`, choose **Design > Render** (F6),
then **File > Export > Export as STL** and save it as `assembly.stl`.
That file is a visualization of the assembled product, not a print-in-place
model. For printing, use the individual STL files or the supplied Bambu project.

Individual-part selectors are `"ring"`, `"support"`, `"leg_x"`, `"leg_y"`,
`"bolt"` and `"nut"`. This release does not depend on the experimental
`details/` tree.

### Image files

The galleries above use files under [images/photos/](images/photos/),
[images/compatibility/](images/compatibility/), and
[images/assembly/](images/assembly/). Individual PNGs are also attached to the
GitHub release. Pastel colors distinguish component types, not required print
colors; identical components share a color.

## Bill of materials and print strength

| Part | Quantity | Infill | Wall loops |
| --- | ---: | --- | ---: |
| Outer-textured indexed ring | 1 | 15% Grid | 2 |
| Upright hollow support, integral studs | 1 | 100% Zig Zag | 6 |
| Long rounded leg | 2 | 40% Grid | 5 |
| Short rounded leg | 2 | 40% Grid | 5 |
| Textured M12 clamp bolt | 1 | 100% Zig Zag | 5 |
| Textured M12 clamp nut | 1 | 100% Zig Zag | 5 |

STL filenames are ring.stl, support.stl, leg_x.stl (long), leg_y.stl (short),
bolt.stl and nut.stl. They are binary STL files, one component per file.

![Eight separate objects on the A1 mini plate](bambu/plate.png)

Printer: Bambu Lab A1 mini, 0.4 mm nozzle, 0.20 mm layers, pink Generic PETG.
The saved temperatures are 240 °C at the nozzle and 65 °C on Textured PEI
for all layers. The support stands on its flat base at 90 degrees on the plate;
all four legs stand on their socket ends, domes up. The eight pieces use
per-object infill settings as shown above, with no reinforcement modifiers.
The modeled cavity in the support remains hollow even at 100% infill.

### Verified slice

Bambu Studio 2.7.1.62 sliced all eight objects on one plate.
Estimated consumption: **117.37 g**, including supports.
Estimated time: **6 h 28 min 10 s**. Inspect both upper ears in Preview
before printing. These are slicer estimates, not physical test results.

## Fit and testing notes

The overall design and core components have been physically printed and tested.
The latest outer-textured, indexed MagSafe ring has also been reprinted and
confirmed to fit and work correctly. Textured versions of the support and legs
were tested during development.

Not every component has been reprinted after the latest minor surface changes,
including the added texture on the bolt head and nut. These final decorative
revisions should not be interpreted as independently print-validated.
Earlier component tests do not establish the strength of the exact v0.3.5
PETG profile.

The nominal footprint is 114 x 96.2 mm. Foot axes are at 14 mm above the table;
the support's flat bottom is at the nominal table plane.
M12 studs project 8 mm; leg sockets are 8.35 mm deep. Avoid overtightening printed
threads. Full infill does not eliminate layer-direction weakness at stud roots.

Support dimples stop 2 mm below the lower edge of the upper indexing disk.
The upper fork retains the known successful local tessellation. Inspect the
sliced fork walls before printing; do not confuse support paths with model walls.

## License

This distribution is **GPL-3.0-or-later**. See the model-root
[LICENSE](../../LICENSE), [third-party notices](../../THIRD_PARTY_NOTICES.md),
and [complete GPL text](../../../../LICENSES/GPL-3.0-or-later.txt).
Historical future licensing plans do not add restrictions to this release.

