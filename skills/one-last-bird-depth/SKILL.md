---
name: one-last-bird-depth
description: Plan, build, place, present, or review One Last Bird background and scenery artwork with coherent scale, ground contact, overlap and parallax. Use for landscape art generation, scenery layout, background showcases and depth corrections; not for unrelated character animation.
---

# One Last Bird scenery depth

Use this skill before composing or presenting scenery, not only after a defect.
Read the current project `AGENTS.md` and `docs/artwork-perspective.md`, inspect the
actual installed source and relevant artwork, then read
[references/depth-and-parallax.md](references/depth-and-parallax.md). The source
project can differ from old exports or previews. This skill does not authorize
unrequested code changes, redraws, lighting changes or gameplay changes.

## Establish the shot and planes

Verify the room, camera view and output panel dimensions. Identify the visible
root/foot contacts, source dimensions/origins, horizon assumption, draw order and
which plane owns each interactive object. A sprite's padded bottom and a canopy
edge are not ground contacts or a horizon. Treat uncalibrated painted scenery as
an art-direction model; do not describe it as measured physical perspective.

Make a short depth plan: front gameplay plane, decorative middle row, distant
row and sky as applicable. Record each plane's scale, ground-contact range,
position and horizontal screen-motion factor. For comparable upright forms on
level ground, farther bases approach the horizon and forms get proportionally
smaller. Check texture scale and overlaps too. A differently sized animal or tree
cannot calibrate distance by itself. Do not move a full-size grove upward as the
only depth correction. Preserve connected branches and root-to-soil joins.

## Keep depth consistent during motion

Define motion factor `r` as screen travel per unit of camera travel: a world
object has `r=1`; distant decoration uses a smaller positive value. With a fixed
camera zoom, a standard horizontal offset is `(1-r)*(camera_x-anchor_x)`, added to
the plane's authored position. Do not confuse this with the offset multiplier
used by GameMaker's tutorial; that multiplier is `1-r`. Do not change vertical
camera behavior or add independent swaying/drifting unless requested.

Keep gameplay terrain, collision cues, food and other interacting props aligned
in world coordinates. A decorative middle row can scroll more slowly when the
user requests it. This later request supersedes the earlier blanket no-parallax
rule only for that decorative row. Keep the bird ahead of scenery and do not
fade scenery around it. Do not restore old extracted-tree drawing as a side effect.

Use separate scenery objects on dedicated GameMaker instance layers. Their room
positions remain the editable layout anchors. GameMaker `layer_x()` does not
move normal object instances: apply the camera-relative draw/instance transform
explicitly once. Match culling to the transformed position, sample the final
camera for this draw, round consistently for pixel art, and verify coverage at
both room ends. Retain native sections where large panoramas would be downscaled;
do not replace them with a blurred whole-image runtime draw.

## Validate the whole composition

Inspect camera-sized crops across the whole route and through overlapping
views, including clearings and ponds. Compare planes separately as well as in
the composite. Reject reversed ground heights, floating root patches, detached
branches, abrupt borders, new gaps and unintended duplicate ponds. Changing
parallax changes the overlaps throughout the route, so a single static crop is
insufficient. Keep existing D/M/N palettes, clearing selectors, wind data encoding
and asset identities unless their change was requested.

For a requested code/layout implementation, preserve an allowlist and recoverable
backups, compile the actual project, and use local Computer Use to inspect the
affected route in motion and selected phase/stage variants. Independent render
comparisons support that review. Report source-art defects separately from new
layout defects, and state actual review limits.

For background showcases, follow the project's three-row/full-width delivery
format and distinguish an artwork composite from a verified game render.

For interactable variety, inspect silhouette differences and the spread of
planted heights, not just resource names. Check the Room Editor's default
object previews as well as runtime sprite selection. Native child objects can
share interaction behavior while exposing distinct placeable designs.
Preserve the requested asset category: this game's food wood is fallen horizontal
logs, not upright stumps. Match the original `spr_ForageLog1/2/3` art and use the
actual `spr_Worm1/2/3` collectible sprites for food cues. See the current AGENTS.md
for the reddish scent requirement and the December 1 correction.

For walking animals and grass, inspect each affected route in both directions
and check visible foot contacts across animation frames. Fixed camera crops and
grass occlusion alone do not establish a grounded path. Separate grass masks
must retain dark blade interiors and exclude rectangular soil strips; inspect
them on a neutral matte before installing, then verify ground-plus-grass
reconstruction and actual actor occlusion.

For requested ambient scenery motion, read
[references/ambient-motion.md](references/ambient-motion.md). Keep gameplay
anchors fixed; distinguish local animation from camera parallax and protect
shorelines, root contacts, native-section joins and availability cues.
