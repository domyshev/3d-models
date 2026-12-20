# Modular Shower Shelf

A 3D-printable basket that mounts to an existing round bathroom rail. Four
80 mm square panels form the drain-through base. Eight upright panels and two
end walls form the basket. The installed prototype was printed in PETG.

![Assembled shelf mounted above a round bathroom rail](photos/installed.jpg)

[Front](photos/front.jpg) · [Top](photos/top.jpg) ·
[Mount detail](photos/mount-detail.jpg) · [Shelf in use](photos/in-use.jpg)

## Download and inspect

The [v1.0.0 release](https://github.com/domyshev/3d-models/releases/tag/shower-shelf-v1.0.0)
includes a ZIP with print files, OpenSCAD sources and documentation. Extract the
ZIP before opening [assembly.scad](assembly.scad) in OpenSCAD. Use **F5** to
preview the shelf. The Customizer can show the reference rail and panel
fasteners. The mount positions are reconstructed from the design and photos.
The assembly view omits the mount fasteners and wall hardware.

![OpenSCAD preview with the reference rail and panel fasteners](photos/assembly-preview.png)

The basket measures approximately **336 × 80 × 71 mm** above the bottom of the
base panels. The two clamps extend below it and have **11.5 mm diameter seats**.
Measure the rail and check clearance around its brackets before printing.

## Print files

| Part | Quantity for the shown layout | File |
| --- | ---: | --- |
| Square base panel, 80 × 80 × 8 mm | 4 | [STL](parts/base-panel.stl) |
| Long wall panel, 80 × 63 × 8 mm | 8 | [STL](parts/long-wall-panel.stl) |
| End wall, 80 × 71 × 8 mm | 2 | [STL](parts/end-wall.stl) |
| Mount bar, 64 × 8 × 24 mm | 2 | [STL](parts/mount-bar.stl) |
| Tube saddle, 46 × 8 × 14 mm | 4 | [STL](parts/tube-saddle.stl) |
| Threaded stud, 28 mm | One per panel joint used | [STL](parts/stud-28.stl) |
| Threaded stud, 37.9 mm | One per mount at the 57 mm axis | [STL](parts/stud-37-9.stl) |
| Threaded stud, 57.9 mm | One per mount at the 6 mm axis | [STL](parts/stud-57-9.stl) |
| Threaded stud, 72 mm | One per mount at the 40 mm axis | [STL](parts/stud-72.stl) |
| Knurled nut, Ø8 × 6 mm | Two per stud | [STL](parts/knob.stl) |

Start with one stud and nut to check thread fit. The workshop used ordinary
15% infill for panels and mounting bars, and 100% infill with eight wall loops
for fasteners. The tall studs were arranged vertically with a 6 mm brim. Lay
the saddle flat with the groove facing up.

## Assembly

1. Join four square panels edge to edge. Place four wall panels along each
   long side, with the three holes through each lower edge aligned with the
   corresponding holes in the base.
2. Fit an end wall against each end of the basket. The lower strip covers the
   end face of the base. Use the aligned holes to join the end wall to the base
   and the two long walls.
3. Dry-fit a mount near each end of the base. The 23 and 57 mm positions on the
   mount bar match the base pattern. Fit the recessed base stud at 57 mm before closing the clamp. Place the two saddles with their grooves facing each
   other around the rail. Their holes line up with the mount bar at 6 and
   40 mm. The longer stud at 40 mm also passes through the base.
4. Check that the nuts engage fully and that the shelf cannot rotate or slide
   on the rail. The photographs show the installed prototype. No load rating
   has been established.

The [source directory](src/) contains the parametric models. The longer studs
use a 5.85 mm smooth diameter, a 5.50 mm nominal thread diameter, and 1 mm
pitch. To regenerate them from `src/fasteners.scad`, select `part="stud"`,
set `thread_length=7` and `thread_diameter=5.50`, and choose
`smooth_length=23.9`, `43.9`, or `58` mm, respectively.

The design and printable files are distributed under the
[GNU GPL, version 3 or later](../../LICENSES/GPL-3.0-or-later.txt).
The threaded parts use Dan Kirshner's
[threads.scad v2.7](src/lib/threads.scad), which retains its original notice.
Copyright © 2026 Ilia Domyshev for the shelf design and photographs.
