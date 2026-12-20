# MagSafe Holder v0.1.0 — original full-height design

[GitHub Release v0.1.0](https://github.com/domyshev/3d-models/releases/tag/v0.1.0)
· [Download Bambu project](bambu/magsafe_holder_v0.1_a1_mini.3mf)
· [Individual STLs](stl/)
· [Historical OpenSCAD source](https://github.com/domyshev/3d-models/blob/v0.1.0/models/magsafe_holder/src/magsafe_holder.scad)
· [Current model](../../README.md)

The original 19-piece modular MagSafe holder uses an elevated lower cross,
replaceable M12-threaded sleeves and rectangular feet. Both the vertical
support angle and the phone angle are adjustable. The author printed and
assembled this design in August 2026 and tested charger retention during normal
phone removal. The upper clamp arms have smooth mating surfaces; complementary
upper indexing was introduced in v0.2.

## Printed holder

| Front | Rear | Empty ring |
| --- | --- | --- |
| ![Front](../../images/full-height/front.png) | ![Rear](../../images/full-height/rear.png) | ![Empty ring](../../images/full-height/empty-clamp.png) |

Real photographs with edited backgrounds.

## MagSafe compatibility

The original official Apple MagSafe Charger used for testing has a nominal
outside diameter of 56 mm and gray rim thickness of 5.5 mm. Later direct
measurements of the same charger established a maximum total thickness of
5.7 mm; see [illustrated measurements](../v0.4/README.md#magsafe-compatibility).
The historical holder pocket depth is 4.7 mm. Measure other charger revisions
before printing.

## Bill of materials and print settings

| Part | Quantity | Infill | Walls |
| --- | ---: | --- | ---: |
| MagSafe clamp ring | 1 | 15% Grid | 2 |
| Vertical support | 1 | 15% Grid | 2 |
| Threaded base | 1 | 15% Grid | 2 |
| Long sleeve | 2 | 100% Zig Zag | 5 |
| Short sleeve | 2 | 100% Zig Zag | 5 |
| Threaded end block | 4 | 15% Grid | 2 |
| M12 hex-socket connector | 4 | 100% Zig Zag | 5 |
| M12 long bolt | 2 | 100% Zig Zag | 5 |
| M12 nut | 2 | 100% Zig Zag | 5 |
| **Total** | **19** | | |

Bambu Lab A1 mini, 0.4 mm nozzle, 0.20 mm Standard layers, Polymaker PolyTerra
PLA Cotton White and organic supports. The supplied one-plate 3MF was
successfully sliced in Bambu Studio 2.7.1.62. Its original estimates were
**103.22 g** of filament including supports and **4 h 9 min** total time.

## Assembly and source

1. Attach the long and short sleeves to the corresponding threaded base studs,
   using the supplied M12 connectors to attach the rectangular end blocks.
2. Fit the vertical support to the lower indexed base joint and secure it with
   an M12 bolt and nut.
3. Fit the compatible charger in the split ring, route its cable without
   pinching, and insert the ring arms into the upper support fork.
4. Insert the second M12 bolt and nut, adjust the angles, and tighten by hand.
   Check for rocking, damaged threads and secure charger retention before
   mounting a phone. Do not force the clamp or overtighten printed parts.

The [historical OpenSCAD entry point](https://github.com/domyshev/3d-models/blob/v0.1.0/models/magsafe_holder/src/magsafe_holder.scad)
uses `part = "all"` for the separated labeled layout and
`part = "assembly"` for the complete holder. `"platform_preview"` shows the
assembled lower base; individual-part selectors provide print exports.
Download the source from the original release tag, not the current development
entry point, to reproduce these STLs.

## Limitations

The elevated support increases the phone's potential fall distance if the
stand tips. The lower articulated cross and threaded connections are relatively
complex; v0.2 introduced the shorter Compact option. For current material and
tightening recommendations, see the [v0.4 guide](../v0.4/README.md).

## License and history

GPL-3.0-or-later. See [LICENSE](../../LICENSE),
[third-party notices](../../THIRD_PARTY_NOTICES.md) and
[release history](../../HISTORY.md).
