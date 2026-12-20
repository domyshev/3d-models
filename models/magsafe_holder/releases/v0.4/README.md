# MagSafe Holder v0.4.0

[Download the A1 mini 3MF](https://github.com/domyshev/3d-models/releases/download/v0.4.0/holder_m10_pink_petg_a1_mini.3mf)
· [Download complete ZIP](https://github.com/domyshev/3d-models/releases/download/v0.4.0/magsafe_holder_v0.4.0.zip)
· [Assembly instructions](#assembly-instructions)

This release introduces replaceable, textured M10 connector tubes and detachable
round feet with separate headless studs. The front and rear tubes are now
37.5 mm long (8 mm longer than the initial v0.4 prototype); both lateral tubes
remain 25.1 mm. There is one stand configuration with 16 printable pieces.

**Print-tested:** the author successfully printed the parts, including the
extended leg design, in pink Generic PETG, assembled the holder, and tested it
in everyday use. It stands securely, holds the phone confidently in portrait
and landscape orientation, and retains the MagSafe charger when the clamp is
firmly hand-tightened. These are practical observations, not a standardized
load or endurance test. The consolidated release plate was slice-verified.

## Printed holder

Real photographs of the printed holder with AI-assisted background cleanup.
The photographs show the printed development build in use; the CAD and 3MF
define the exact release dimensions.

| Front | Back |
| --- | --- |
| ![Front](images/photos/04-front.png) | ![Back](images/photos/05-back.png) |

| Nut side | Bolt side |
| --- | --- |
| ![Nut side](images/photos/02-side-nut.png) | ![Bolt side](images/photos/03-side-bolt.png) |

| Landscape mode | Portrait mode |
| --- | --- |
| ![Landscape](images/photos/06-landscape-phone.png) | ![Portrait](images/photos/08-portrait-phone.png) |

| Phone mounted, rear | Underside |
| --- | --- |
| ![Rear with phone](images/photos/07-phone-rear.png) | ![Underside](images/photos/01-bottom.png) |

## MagSafe compatibility

The measured original Apple MagSafe Charger used for testing has an outside
diameter of **56 mm**, a gray rim thickness of **5.5 mm**, and a maximum overall
thickness including the white charging face of **5.7 mm**. Measure your charger
before printing. These measurements refer to this charger, not all Apple
revisions or third-party chargers. The following caliper-annotated photographs
are reused from the earlier release because the measured charger is unchanged.

| Front | Back |
| --- | --- |
| ![Front diameter](images/compatibility/charger-front-diameter.png) | ![Rear diameter](images/compatibility/charger-back-diameter.png) |

![Side thickness](images/compatibility/charger-side-thickness.png)

## Assembly views

CAD renderings of the exact release model, not photographs. Different component
types use different pastel colors; identical parts share one color.

| Straight view A | Straight view B |
| --- | --- |
| ![View A](images/assembly/view-a.png) | ![View B](images/assembly/view-b.png) |

| Perspective A | Perspective B |
| --- | --- |
| ![View C](images/assembly/view-c.png) | ![View D](images/assembly/view-d.png) |

## Material and tightening recommendations

**PETG is recommended, at least for the MagSafe retaining ring.** In the
author's experience, a PLA ring can crack when the clamping nut is tightened
strongly. The printed and tested holder uses Generic PETG throughout.

Tighten the M12 clamp nut by hand. Gloves or a cloth can give a better grip and
make firm hand-tightening easier. A wrench is optional, but gives enough
leverage to overtighten the joint and damage the printed parts; use it at your
own discretion and avoid excessive force. Do not use a power driver.
With reasonable, firm hand-tightening, the author found that the MagSafe ring
holds securely and the charger does not pop out. Stop if parts deform or crack.

## Assembly instructions

1. Remove brim and supports; clean the threads, bolt holes, and indexing teeth.
2. Screw the two 37.5 mm tubes onto the opposing front and rear M10 studs;
   screw the two 25.1 mm tubes onto the lateral studs. All threads are right-hand.
3. Use a 5 mm hex key to start each 14 mm stud in the blind socket of a foot.
   The nominal engagement is 6 mm in the foot and 8 mm in the tube. Do not
   force the stud against the blind floor. Attach the feet to the tubes.
4. Fit the compatible MagSafe charger in the ring with the white charging face
   toward the phone. Route the cable without pinching it.
5. Insert the ring between the support ears. Align the holes and indexing teeth,
   insert the M12 bolt, and start the nut by hand. Set the angle and tighten as
   described above. Do not force misaligned teeth together.
6. Check that the stand sits securely, all threads are seated, and the charger
   is retained before mounting the phone. The support intentionally clears
   the table; the four round feet carry the load. Check stability in both
   phone orientations and do not use damaged components.

## Bill of materials and print settings

| Part | Quantity | Overall infill | Walls |
| --- | ---: | --- | ---: |
| Ring | 1 | 15% Grid | 2 |
| Support | 1 | 25% Grid | 6 |
| Long tube, 37.5 mm | 2 | 25% Grid | 5 |
| Short tube, 25.1 mm | 2 | 25% Grid | 5 |
| Detachable round foot | 4 | 25% Grid | 5 |
| M10 foot stud, 14 mm | 4 | 100% Zig Zag | 5 |
| M12 clamp bolt | 1 | 100% Zig Zag | 5 |
| M12 clamp nut | 1 | 100% Zig Zag | 5 |

The support and tube socket regions have local 100% infill modifiers (nine
total); these are slicer settings, not printable extra bodies. The feet have
no modifiers. Tube sockets are M10 × 1.5, 8.35 mm deep; feet are 28 mm diameter
and 8.25 mm thick with 6 mm blind sockets. The support's four studs project
8 mm; the M12 clamp is independent of the M10 leg joints. The nominal footprint
is 114.5 × 96.7 mm.

**Printer:** Bambu Lab A1 mini, 0.4 mm nozzle, 0.20 mm layers, pink Generic
PETG, 240 °C nozzle and 65 °C Textured PEI bed for all layers. Tubes and separate
studs print vertically with 2 mm outer brim; feet print socket-side down with
smooth outer faces up. The ring and support use tree supports. The ring's
annular faces are smooth, with texture on its outer rim and arms.

The consolidated release plate was sliced with Bambu Studio 2.7.1.62 without
skipped or out-of-bounds objects. Estimated consumption including supports:
**96.15 g**; estimated total time: **5 h 55 min 16 s**.

![Saved print plate](bambu/plate.png)

## Files and views

- [Bambu Studio project](bambu/holder_m10_pink_petg_a1_mini.3mf), one plate of 16 objects.
- [Eight individual STLs](stl/) — print the quantities in the table.
- [OpenSCAD source](src/magsafe_holder.scad), self-contained with the pinned thread library.

OpenSCAD starts with `part = "assembly";`. Press F5 to preview. Change to
`part = "layout";` for the separated parts or select `support`, `ring`,
`leg_x`, `leg_y`, `foot`, `foot_stud`, `bolt` or `nut` for one printed part.
Use F6 for full thread geometry before exporting. A whole assembled STL is
for viewing, not print-in-place; export the individual parts for printing.

The M10 parts are not interchangeable with the older M12 base of v0.3.
Historical releases remain available via [the release history](../../HISTORY.md).

## License

OpenSCAD source and existing GPL grants remain GPL-3.0-or-later.
The original author's rights in the v0.4.0 printable geometry are additionally
licensed under CC BY 4.0; see [PRINTABLE-LICENSE.md](PRINTABLE-LICENSE.md).
See [LICENSE](../../LICENSE),
[third-party notices](../../THIRD_PARTY_NOTICES.md) and
[full GPL text](../../../../LICENSES/GPL-3.0-or-later.txt).
