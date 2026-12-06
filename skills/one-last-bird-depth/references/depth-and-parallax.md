# Depth references and project application

Checked November 24, 2026. These notes summarize accessible primary teaching and
production material. They do not reproduce handbook illustrations or claim a
full book was read.

- [The Walt Disney Family Museum, Multiplane Educator Guide](https://www.waltdisney.org/sites/default/files/030114_MultiplaneGuideFINAL.pdf), pp. 2–3: separate foreground, middle and background planes allow depth-dependent motion. The guide describes testing perspective, proportion and timing together. Apply the multiplane principle; it is not evidence that Disney used this project's GML or numeric settings.
- [Fredo Durand, MIT, Linear Perspective](https://people.csail.mit.edu/fredo/Depiction/14_Perspective/perspective.pdf), slides 7–8 and 17: use overlap, relative size, position around the horizon, shading and texture gradients together; recognize the viewpoint assumption. Natural terrain or unequal object heights can break a simple baseline rule.
- [Bruce MacEvoy, Handprint: Central Perspective](https://www.handprint.com/HP/WCL/perspect2.html), construction steps 5–8: tie a familiar form's size and ground anchor to the viewing horizon rather than selecting them independently. [Perspective in the World](https://www.handprint.com/HP/WCL/perspect1.html) provides the larger context.
- [GameMaker, Coffee-Break Parallax Scrolling](https://gamemaker.io/en/blog/coffee-break-tutorials-parallax-scrolling-gml): camera-relative layer offsets create different apparent scrolling speeds; maintain sufficient background coverage. Its background-layer offset coefficient is different from the screen-motion coefficient used in this skill.
- [GameMaker manual, layer_x](https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Asset_Management/Rooms/General_Layer_Functions/layer_x.htm): normal object instances stay at their instance coordinates when a standard room layer is offset. This is why a renderer that draws scenery instances needs an explicit transform.
- [Ernest Norling, Perspective Made Easy, Dover](https://store.doverpublications.com/collections/art-instruction/products/9780486404738), ISBN 9780486404738: handbook reference already listed by the project. Only publisher information has been verified; the full book was not accessed. Do not attribute uninspected exercises or precise production recipes to it.

## Practical depth model

For comparable equal-height upright forms on level ground with a shared view,
`s=(rear_contact_y-H)/(front_contact_y-H)` relates projected scale and contact
height. Here y grows downward and H is the assumed horizon. This simplified
model does not calibrate flattened paintings with different viewpoints. Compare
recognizable trunks, ground texture and overlap before choosing a transform.

For fixed zoom, `draw_x=authored_x+(1-r)*(camera_x-anchor_x)` gives screen motion
`-r*camera_delta`. Set `r=1` for gameplay anchors; a smaller value produces slower
apparent travel. Choose depth-appropriate factors and verify the result at normal
game speed rather than claiming a numeric ratio is universally correct.

[GameMaker `round`](https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Maths_And_Numbers/Number_Functions/round.htm)
rounds exact halves to the nearest even integer. Use the same rule in reference
calculations. A rounded camera-offset difference can change a short measurement
by one pixel from its nominal factor; test the rounded displacement and check
that the error stays bounded rather than treating it as cumulative drift.

Measure coverage after scaling: `draw_x+scaled_width` must cover the right edge,
and the left/top/bottom must cover their corresponding edges. Transparent source
art can reveal a deeper layer even when its alpha is close to opaque. Inspect
room ends and clearings, including D/M/N. Do not assume a panorama is seamless;
if wrapping is unnecessary within the room, keep the unique composition intact.

## Current project constraints

The front Forest panorama includes the gameplay pond and world-ground reference.
Food sources, nearby props and collision cues belong to that world plane. The
middle/back panorama is decorative and can use the user's requested slower
parallax. Both remain separate object instances on separate layers. The bird
stays in front, without a local fade. Prefer changes to placement, scale and
camera-relative drawing while preserving source art and encoded wind metadata.

The Nov 24 diagnosis found the distant painting still at scale 1, with the visible
bank around source y1000–1150, while the approved smaller middle grove has roots
around y670–843. Those source-art observations explain why independently correct
rows can combine into reversed depth. A correction must be assessed in the final
camera, not inferred from resource names such as “Back” or “Front”.
