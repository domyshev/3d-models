# MagSafe Holder v0.4 — printed M10 build

The author successfully printed the [pink PETG A1 mini project](bambu/holder_m10_pink_petg_a1_mini.3mf)
on 2026-12-13. This snapshot preserves that exact 3MF and its corresponding
OpenSCAD source. It is not a tagged release or a formal load test.

Open [src/magsafe_holder.scad](src/magsafe_holder.scad) for the assembly view.
Set `part = "layout"` to show separate components, or select `support`, `ring`,
`leg_x`, `leg_y`, `foot`, `foot_stud`, `bolt` or `nut` for individual exports.
Use a full render for printed thread geometry.

## Assembly

- One support with four integral right-hand M10 × 1.5 studs, 8 mm exposed.
- Two 29.5 mm tubes for the X axis and two 25.1 mm tubes for the Y axis. Both
  ends have right-hand M10 × 1.5 sockets.
- Four 28 × 8.25 mm feet with smooth outer faces, textured sides and 6 mm
  blind sockets. Four 14 mm studs join the tubes to the feet. The studs
  take a 5 mm hex key at either end; engage 6 mm in the foot and 8 mm in the tube.
- One indexed MagSafe ring with smooth annular faces and textured outer rim
  and arms. Use the M12 clamp bolt and nut to attach it to the support.

These M10 legs do not fit the M12 support of v0.3. Tighten printed threads by
hand and do not force the removable studs against the blind socket floors.

## Saved print settings

Bambu Lab A1 mini, 0.4 mm nozzle, 0.20 mm layers, pink Generic PETG, 240 °C
nozzle and 65 °C Textured PEI bed. One plate holds all 16 pieces. The feet print
socket-side down at 25% infill and five walls, without local reinforcement
modifiers. The tubes and removable studs print vertically with 2 mm outer brims.

The [model license](../../LICENSE) and [third-party notices](../../THIRD_PARTY_NOTICES.md) apply.
