# Step 1: Diffusor

3D-Printed Parts:

| Filename                            | Thumbnail                               | Required | Notes |
| ----------------------------------- | --------------------------------------- | -------- | ------|
| `../print/diffusor/diffusor.stl`    | <img src="./diffusor/diffusor.png"/>    | 2        | Standard white PLA gave best diffusor effect |
| `../print/diffusor/grid_middle.stl` | <img src="./diffusor/grid_middle.png"/> | 2        | Use full black PETG for best stability and contrast |
| `../print/diffusor/grid_side.stl`   | <img src="./diffusor/grid_side.png"/>   | 4        | Use full black PETG for best stability and contrast |

**Printing `diffusor.stl`:** the STL is already turned into print orientation, with the closed surface on the print bed. Print it like that **without supports**.

**Wall generator:** set it to *Arachne* for `diffusor.stl`, `grid_middle.stl` and `grid_side.stl` (Bambu Studio: *Quality* > *Wall generator*). The cup walls of the diffusor (0.3 mm) and the end walls of the grids (0.35 mm) are thinner than one line. The default *Classic* leaves them out: of the diffusor cups it prints only small pieces in the corners. Check the preview of the diffusor at about 2 mm height: every pixel needs a closed square wall.

[`diffusor_P2S.3mf`](../print/diffusor/diffusor_P2S.3mf) is a Bambu Studio project with both diffusors on one plate for the Bambu Lab P2S (0.4 mm nozzle, *0.20mm Standard*, PLA Basic, textured PEI plate, 20 % gyroid infill, wall generator *Arachne*, no supports; slicer estimate about 3 h 15 min and 53 g). Not test printed.

Assembly:
- Snap in the grids to the diffusor from both directions
- Use the larger "middle grid" to tie both diffusor part together as shown in assembly animation
- One outside wall of the "diffusor_side" is a little thinner than the other wall. Use this to face to the middle grid to achieve best look  
- make sure the upper grid is fully pressed in so that surface of diffusor and grid is fully leveled, this may require some force

![assembly](./diffusor/diffusor_assembly.gif)

Detailed view of the different layers of the diffusor in its final assembly position:
![detail](./diffusor/details_diffusor.jpg)

[Next step](./step_2.md) | 
[Back to overview](../README.md) 