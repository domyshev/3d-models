# Printable Models by Ilia Domyshev

This repository contains curated, release-ready 3D-printable models designed
by Ilia Domyshev. Each model is maintained in its own directory with source
files, documentation, licensing information, and any required third-party
notices.

## Models

- [Modular MagSafe Holder](models/magsafe_holder/README.md) — a tested,
  adjustable desktop holder for the official Apple MagSafe Charger, built as
  a modular OpenSCAD construction system.
  [Latest release: v0.4.0](models/magsafe_holder/releases/v0.4/README.md) includes
  detachable M10 legs and a print-tested pink PETG design for the A1 mini.

  <p>
    <a href="models/magsafe_holder/releases/v0.4/images/photos/06-landscape-phone.png"><img src="models/magsafe_holder/releases/v0.4/images/photos/06-landscape-phone.png" height="180" alt="MagSafe holder with an iPhone in landscape mode"></a>
    <a href="models/magsafe_holder/releases/v0.4/images/photos/04-front.png"><img src="models/magsafe_holder/releases/v0.4/images/photos/04-front.png" height="180" alt="MagSafe holder front view with charger installed"></a>
  </p>

- [Modular shower shelf](models/modular_shower_grid/README.md) — a printable
  basket that clamps to a round rail, with a complete OpenSCAD assembly.

  <p>
    <a href="models/modular_shower_grid/photos/installed.jpg"><img src="models/modular_shower_grid/photos/installed.jpg" height="180" alt="Empty shower shelf mounted above a round rail"></a>
    <a href="models/modular_shower_grid/photos/in-use.jpg"><img src="models/modular_shower_grid/photos/in-use.jpg" height="180" alt="Shower shelf with bottles and a sponge"></a>
  </p>

## Component library

The [details library](details/README.md) documents independently reusable parts
and their design evolution. It is not required to open or print the projects
in `models/`. Experimental component variants are kept separate from releases.

## Repository conventions

- Model-specific documentation and licensing are stored with each model.
- Vendored dependencies are pinned to explicit versions for reproducible
  rendering.
- Generated print files and release artifacts are published alongside each
  corresponding model version.
