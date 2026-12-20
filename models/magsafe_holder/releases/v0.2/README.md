# MagSafe Holder v0.2.0 — Full-Height and Compact

[GitHub Release v0.2.0](https://github.com/domyshev/3d-models/releases/tag/v0.2.0)
· [Full-Height Bambu project](full-height/bambu/magsafe_holder_full_height_v0.2_a1_mini.3mf)
· [Compact Bambu project](compact/bambu/magsafe_holder_compact_v0.2_a1_mini.3mf)
· [Historical OpenSCAD source](https://github.com/domyshev/3d-models/blob/v0.2.0/models/magsafe_holder/src/magsafe_holder.scad)
· [Current model](../../README.md)

Version 0.2 introduces two selectable configurations that share the upper
retaining ring, support and M12 hardware. Both use complementary radial
indexing on the clamp arms and upper fork.

- **Full-Height** retains the elevated cross and the four integrated studs.
- **Compact** replaces the lower cross with a 24 mm indexed lug and a 44 mm
  shared stud (two 8 mm threaded ends and a 28 mm smooth center). Its
  four flat end blocks measure 28 × 28 × 12 mm.

The author printed and assembled the Compact design successfully. The feet were
attached with double-sided mounting tape; a second tape layer under the rear
foot compensated for slight rocking. This is a practical test observation,
not a claim that every print will sit perfectly level.

## Printed holder

### Compact

| Front with charger | Front without charger |
| --- | --- |
| ![Front installed](../../images/compact/front-with-magsafe.png) | ![Front empty](../../images/compact/front-empty.png) |

| Rear with charger | Rear without charger |
| --- | --- |
| ![Rear installed](../../images/compact/rear-with-magsafe.png) | ![Rear empty](../../images/compact/rear-empty.png) |

### Full-Height

| Front | Rear | Empty ring |
| --- | --- | --- |
| ![Front](../../images/full-height/front.png) | ![Rear](../../images/full-height/rear.png) | ![Empty ring](../../images/full-height/empty-clamp.png) |

Real photographs with edited backgrounds. Full-Height photographs also illustrate
the original v0.1 configuration.

## MagSafe compatibility

The measured original Apple charger is 56 mm in outside diameter, 5.5 mm thick
at the gray rim and 5.7 mm at its thickest point. See the
[annotated charger photographs](../v0.4/README.md#magsafe-compatibility).
Measure your charger before printing; compatibility with other revisions is
not established.

## Bill of materials and print settings

| Part | Full-Height | Compact |
| --- | ---: | ---: |
| Indexed MagSafe clamp ring | 1 | 1 |
| Vertical support | 1 | 1 |
| Configuration-specific threaded base | 1 | 1 |
| Long sleeve | 2 | 2 |
| Short sleeve | 2 | 2 |
| Configuration-specific threaded end block | 4 | 4 |
| M12 hex-socket connector | 4 | 4 |
| M12 long bolt | 2 | 1 |
| M12 nut | 2 | 1 |
| 44 mm compact shared stud | 0 | 1 |
| **Total** | **19** | **18** |

Both A1 mini projects use PolyTerra PLA, 0.4 mm nozzle, 0.20 mm Standard layers
and organic supports. Sleeves, connectors, bolts and nuts use 100% Zig Zag
infill with five walls; the Compact base and shared stud also use this setting.
Other parts use 15% Grid and two walls. The original slice estimates were
**105.43 g / 4 h 26 min** for Full-Height and **111.00 g / 4 h 32 min** for Compact.

## Files and assembly

- [Shared STLs](shared/stl/) — seven component types for both configurations.
- [Full-Height-specific STLs](full-height/stl/) — base and end block.
- [Compact-specific STLs](compact/stl/) — base, end block and shared stud.
- [Full-Height 3MF](full-height/bambu/magsafe_holder_full_height_v0.2_a1_mini.3mf)
  and [Compact 3MF](compact/bambu/magsafe_holder_compact_v0.2_a1_mini.3mf).

1. Choose one configuration and print the quantities in the table.
2. Assemble the lower base and sleeves with the M12 connectors and end blocks.
   For Full-Height, attach the support to the lower cross using its second
   bolt and nut. For Compact, use the shared stud through the lower fork and
   indexed lug; the opposing sleeves also engage its threaded ends.
3. Fit the measured charger into the split retaining ring. Route the cable
   without pinching it. Seat the upper indexing teeth, insert the M12 bolt,
   start the nut by hand and set the phone angle.
4. Check the stand on a level table and inspect every joint before mounting
   a phone. Do not force the threads or overtighten.

Open the [original parametric source](https://github.com/domyshev/3d-models/blob/v0.2.0/models/magsafe_holder/src/magsafe_holder.scad)
from the v0.2.0 tag. Select `configuration = "full_height"` or
`"compact"`, and then `part = "assembly"` or `"all"` for the assembled
or separated view. Individual-part selectors export printable components.
The historical source and its vendored library are available in that tag.

For current material and manual-tightening recommendations, refer to
[v0.4](../v0.4/README.md). The M10 legs of v0.4 are not interchangeable with
these M12 base components.

## License and history

GPL-3.0-or-later. See [LICENSE](../../LICENSE),
[third-party notices](../../THIRD_PARTY_NOTICES.md) and
[release history](../../HISTORY.md).
