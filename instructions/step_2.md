# Step 2: Base

Note: no part of the base will be visible any longer once the cover is attached, so you can use up leftover filament

> [!NOTE]
> In December 2026 the locks of all five base parts moved by 0.8 mm to make the wall next to two screw holes thicker (1.2 mm instead of 0.4 mm). Parts from before and after this change do not fit together, so print all five from the same version. The new version has not been test printed yet.

| Filename                             | Thumbnail                                | Required | Notes |
| ------------------------------------ | -----------------------------------------| -------- | ------|
| `../print/base/base_left.stl`        | <img src="./base/base_left.png"/>        | 1        | Invisible in assembled state |
| `../print/base/base_right.stl`       | <img src="./base/base_right.png"/>       | 1        | Invisible in assembled state |
| `../print/base/base_middle.stl`      | <img src="./base/base_middle.png"/>      | 1        | Invisible in assembled state |
| `../print/base/base_lower_left.stl`  | <img src="./base/base_lower_left.png"/>  | 1        | Invisible in assembled state |
| `../print/base/base_lower_right.stl` | <img src="./base/base_lower_right.png"/> | 1        | Invisible in assembled state |

Assembly:
- Connect the parts of the lower base via the locks 
- Most electronics go into the lower part of the base, see [What goes where](#what-goes-where). Make sure to have them installed before going on
- Connect the parts of the upper base via the locks
- The WS2812 LED grid is laid in the sunken part of the upper base. Solder the connection wires to the matrix and connect them to the electronics in the lower base
- Prepare push button assembly by soldering the wires of the 4 button module to the ESP and make them stick out the holes  
- Put upper part of base atop of lower part
- Screw both parts together with 14 screws from the bottom (the screw holes on the upper part are foreseen for wall hangings via screws)

![assembly](./base/base_assembly.gif)

## What goes where

![Position of the electronics](./base/electronics_placement.png)

| No. | Part | Position in the housing | GPIO in AWTRIX 3 |
| --- | ---- | ----------------------- | ---------------- |
| 1 | ESP32 (WROVER, USB-C) | Between the two rails on the right, **components facing down**. Only then the USB-C socket meets the oval opening. | |
| 2 | DFPlayer Mini (optional) | Tray next to the ESP32, card holder facing down. The microSD card goes in through the flat slot. | 23 (RX), 18 (TX) |
| 3 | Buzzer, 12 mm diameter (optional) | Round pocket in the right wall, inserted from outside before the cover is mounted. Legs through the slot, sound through the 3.5 mm hole in the cover. | 15 |
| 4 | Light sensor LDR GL5516 (optional) | In the 6 mm hole of the right cover, legs through the slot in the base. | 35 |
| 5 | Loudspeaker, 40 x 20 mm (optional) | Recess in the left wall behind the sound slots. The recess is 41 x 21 mm. | connected to the DFPlayer |
| 6 | 4 push button module | Long side of the housing, see [step 3](./step_3.md). The two middle buttons are connected in parallel. | 26 (left), 27 (middle), 14 (right) |
| 7 | Screws and wall mount | 3 of the 7 cover screws are on the left and right side. The four keyholes are for hanging it on a wall. | |
| 8 | BOOT and EN buttons of the ESP32 | Two 3 mm holes in the bottom, left and right of the USB socket. Press the buttons with a paper clip. | |

The LED matrix (GPIO 32) lies in the upper base and is not shown in the sketch. The GPIO numbers come from the
[AWTRIX 3 documentation](https://github.com/Blueforcer/awtrix3/blob/main/docs/hardware.md). AWTRIX 3 also supports a battery and a
temperature/humidity sensor. This housing has no place for them, see the [notes](../README.md#notes).




[Previous step](./step_1.md) |
[Next step](./step_3.md) |
[Back to overview](../README.md) 