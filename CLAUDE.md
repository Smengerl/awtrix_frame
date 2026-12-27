# AWTRIX frame

## Exporting the print files

The STL files in `print/<group>/`, the part pictures in `print/png/` and the renderings in `instructions/renderings/`
are generated from the Fusion design `awtrix` with the [AutoExporter](https://github.com/Smengerl/fusion-exporter),
expected next to this repository. Never edit them by hand. **Whenever something changes in Fusion that shows in a part
or a picture, export again.**

With `awtrix` open and active in Fusion, run from the root of this repository:

```bash
./print/export.sh
```

It writes 12 STL files, 12 part pictures and the renderings `back`, `left`, `right`, `top`.

Not generated: `print/antislip/antislip.stl` (a plain 32 x 6 x 2 mm box, the design has no body for it), the
`.3mf` project, the pictures and animations in `instructions/<step>/` and the photos.

### Settings kept in the Fusion design

The design has one component; every part is a body in it.

- The 12 printed bodies have a print bed face and are named like their STL file.
- Excluded from print: `Acryl` (bought) and the second copies `Diffusor_left (1)`, `Grid_middle_lower`,
  `Grid_middle_lower (1)`, `Grid_middle_lower (2)`, `Grid_middle_upper (2)`.
- Materials: `PLA` for the diffuser, `PETG` for the other printed bodies.
- Named views (`fusion_export.py --doc awtrix views`): `back`, `left`, `right`, `top`, all bodies visible. The older
  views `UNTERSEITE`, `Pushbutton` and `Pushbutton_clicker` are not used in the repository.

### After the export

- Look at the pictures, then check `git diff --stat`. A pale slanted veil over a picture is a Fusion display error:
  close the design without saving, open it again and repeat.
- Quantities are **not** in the design: `fusion_export.py --doc awtrix bom` counts each body once. Print `diffusor` 2x,
  `grid_middle` 2x, `grid_side` 4x.
- If an STL changed, slice it again and update weight and print time in `README.md`.
- The design is kept read-only (limit of 10 editable documents). If you unlock it for a change, save and lock it again.
