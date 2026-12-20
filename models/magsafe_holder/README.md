# Modular MagSafe Holder

**Versions:** [v0.4 — current](releases/v0.4/README.md) ·
[v0.3 — integral rounded legs](releases/v0.3/README.md) ·
[v0.2 — Full-Height and Compact](releases/v0.2/README.md) ·
[v0.1 — original](releases/v0.1/README.md) ·
[All GitHub releases](https://github.com/domyshev/3d-models/releases).

## Start here

1. [Download the pink PETG A1 mini Bambu Studio project](https://github.com/domyshev/3d-models/releases/download/v0.4.0/holder_m10_pink_petg_a1_mini.3mf).
2. [Download the complete v0.4.0 ZIP](https://github.com/domyshev/3d-models/releases/download/v0.4.0/magsafe_holder_v0.4.0.zip) for source, STLs, images, and license files.
3. [Read the assembly instructions](releases/v0.4/README.md#assembly-instructions).

**Print-tested:** the author successfully printed the parts in pink Generic PETG,
assembled the stand and verified stability and phone retention in everyday use.
The final consolidated plate is slice-verified. This is not a formal load test.

![Printed holder with MagSafe charger](releases/v0.4/images/photos/04-front.png)

## Version 0.4 — detachable M10 legs

The current [v0.4.0 release](https://github.com/domyshev/3d-models/releases/tag/v0.4.0)
contains one 16-piece design with replaceable tubes, detachable round feet,
and headless M10 studs. The front/rear tubes are 37.5 mm long and the lateral
tubes are 25.1 mm long. Both ends of every tube use right-hand threads.

| Landscape mode | Portrait mode |
| --- | --- |
| ![Landscape](releases/v0.4/images/photos/06-landscape-phone.png) | ![Portrait](releases/v0.4/images/photos/08-portrait-phone.png) |

Real photographs with AI-assisted background cleanup.

**Material:** use PETG at least for the retaining ring. The author observed that
a PLA ring may crack under strong nut tightening. Tighten the nut firmly by
hand, using gloves or a cloth for grip. A wrench can overtighten the joint.
See the [material and tightening recommendations](releases/v0.4/README.md#material-and-tightening-recommendations).

## MagSafe compatibility

The tested original Apple charger measures **56 mm in diameter**, **5.5 mm
at the gray rim**, and **5.7 mm at its thickest point**. Compare your charger
before printing. These measurements do not establish compatibility with every
Apple revision or third-party charger.
[Annotated photographs](releases/v0.4/README.md#magsafe-compatibility).

## Printing and assembly

- [Print settings, parts and slicer estimates](releases/v0.4/README.md#bill-of-materials-and-print-settings).
- [Step-by-step assembly](releases/v0.4/README.md#assembly-instructions).
- [OpenSCAD source](releases/v0.4/src/magsafe_holder.scad), assembled by default.
- [Historical designs](HISTORY.md), including v0.3 integral legs and the older
  v0.2 Full-Height and Compact configurations.

The M10 legs are not compatible with the M12 base of v0.3. Use the self-contained
release source, not the older development source under `src/`.

## License and dependencies

OpenSCAD source and existing GPL grants remain GPL-3.0-or-later. The v0.4.0
printable model geometry is additionally available under CC BY 4.0 for the
original author's rights; see the [printable model license](releases/v0.4/PRINTABLE-LICENSE.md).
See [LICENSE](LICENSE),
[full GPL text](../../LICENSES/GPL-3.0-or-later.txt) and
[third-party notices](THIRD_PARTY_NOTICES.md) for the pinned threading library.
Future licensing ideas in [LICENSING_PLANS.md](LICENSING_PLANS.md) do not add
restrictions to this release.
