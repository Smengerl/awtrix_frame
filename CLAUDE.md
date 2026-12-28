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

It writes 13 STL files, 13 part pictures and the renderings `back`, `left`, `right`, `top`.

The animations `instructions/<step>/<step>_assembly.gif` come from the storyboards of the design, see [Assembly animations](#assembly-animations).

Not generated: the `.3mf` project, the pictures in `instructions/<step>/` and the photos.
The pictures of the lower base and the push buttons there are cropped copies from `print/png/`.
`instructions/base/electronics_placement.png` shows views of the design with labels added by hand: draw it again if an
opening or the position of a part changes.

### Settings kept in the Fusion design

Each part is a component. The end of the timeline must be active: if the marker stands further up, the screws and pads are missing.

- The 13 printed components have a print bed face and are named like their STL file.
- Excluded from print: `Acryl` (bought), the second copies `Diffusor_left`, `Grid_left_lower`, `Grid_left_upper`,
  `Grid_middle_lower`, `Grid_right_lower`, the other pads `Rubber_back`, `Rubber_upright`, and the bought electronics
  `_ESP32`, `_DFPlayer`, `_Buzzer`, `_LDR`, `_Loudspeaker`, `_Button PCB`, `_LED_Matrix`.
- The electronics are simplified. Taken from data: matrix 320 x 80 mm with 10 mm pitch. Assumed: loudspeaker 40 x 20 mm,
  outline of the button board (its holes match `pushbutton_base`), heights and small components.
- One pad in `Rubber_back` is only 20.5 mm long on purpose: it keeps the hole for the BOOT/EN button free.
- Materials as in the printer settings of `README.md`: `PLA` for the diffuser, `TPU` for the pads, `PETG` for all other printed parts.
  A new material also resets the colour: set the appearance again (white, or `PETG grau` for the lower base and the push buttons).
- `Acryl` has its own appearance `Acryl schwarz getönt`. The library glass looks grey in front of the white diffuser.
- Named views (`fusion_export.py --doc awtrix views`): `back`, `left`, `right`, `top`, all bodies visible. The older
  views `UNTERSEITE`, `Pushbutton` and `Pushbutton_clicker` are not used in the repository.

### After the export

- Look at the pictures, then check `git diff --stat`. A pale slanted veil over a picture is a Fusion display error:
  close the design without saving, open it again and repeat.
- Quantities are **not** in the design: `fusion_export.py --doc awtrix bom` counts each component once. Print `diffusor` 2x,
  `grid_middle` 2x, `grid_side` 4x, `antislip` 11x.
- An STL can differ only in how finely curves are divided (up to 0.04 mm): that is not a change.
- If an STL changed, slice it again and update weight and print time in `README.md`.
- The design is kept read-only (limit of 10 editable documents). If you unlock it for a change, save and lock it again.

## Assembly animations

Each step has its own storyboard in the design `awtrix` (800 x 600), published as a video and converted to GIF. They follow the
steps in `instructions/step_*.md`: if a step changes there, change the storyboard too.

| Storyboard | GIF | Length |
| ---------- | --- | ------ |
| `Montage_1_Diffusor` | `instructions/diffusor/diffusor_assembly.gif` | 6 s |
| `Montage_2_Base` | `instructions/base/base_assembly.gif` | 14 s |
| `Montage_3_Pushbutton` | `instructions/pushbutton/pushbutton_assembly.gif` | 7 s |
| `Montage_4_Cover` | `instructions/cover/cover_assembly.gif` | 14 s |

`Diffusor`, `Base`, `Pushbutton` and `Cover` are the older storyboards without the electronics.

1. Open `awtrix`, switch to the workspace *Animation* and activate the storyboard.
2. Switch view recording **on** (*View*), otherwise the video ignores the camera moves. While it is on, do not zoom, pan or
   orbit: each move is recorded.
3. *Publish > Publish Video*: current storyboard, 800 x 600. Save as MP4 on the computer, outside this repository.
4. Convert it from the root of this repository, for example `base.mp4`:

   ```bash
   ffmpeg -y -i base.mp4 -vf "fps=10,split[a][b];[a]palettegen=max_colors=64:stats_mode=full[p];[b][p]paletteuse=dither=none:diff_mode=rectangle" -loop 0 instructions/base/base_assembly.gif
   ```

5. Close the design without saving.

## Fusion archive

`print/fusion_export.f3z` is the complete design `awtrix` including the linked screws and storyboards. Save the design first, wait until the
upload is finished, then *File > Export*, type *f3z*, on the computer. Do not switch to another design until the file is there.
