# One Last Bird: perspective and grounded scenery

Use this guide before composing Forest rows, placing scenery, or reviewing
floating-looking trees. This is an artwork workflow, not authorization to edit
game code, camera settings, interactions, collisions or lighting.

The reusable entry point is `skills/one-last-bird-depth/SKILL.md`; apply it before
background art work and showcases. Its researched depth/parallax reference adds
the Disney museum multiplane guide and GameMaker's official parallax guidance.
The user's November 24 correction explicitly permits slower scrolling for the
decorative middle/back row. Keep the front gameplay plane and food sources aligned.
`layer_x()` does not move ordinary GameMaker object instances, so those rows need
one explicit camera-relative transform in their renderer.

## Researched references

Reviewed on 2026-11-12. Notes below are paraphrases, not copied illustrations.

- [Bruce MacEvoy, Handprint: Perspective in the World](https://www.handprint.com/HP/WCL/perspect1.html).
  Useful principles: a coherent viewpoint and ground plane; relative size,
  height relative to the horizon, occlusion and texture density work together
  to convey distance. Geometry alone does not establish believable depth.
- [Handprint: Central Perspective](https://www.handprint.com/HP/WCL/perspect2.html).
  The distance/size construction provides the basis for proportional scaling
  and a ground grid. Use the geometry as a check on the composition rather
  than assigning arbitrary sizes and independently raising objects.
- [Fredo Durand, MIT: Linear Perspective, The Art and Science of Depiction](https://people.csail.mit.edu/fredo/Depiction/14_Perspective/perspective.pdf).
  The lecture identifies size, position relative to the horizon, occlusion,
  shadows and texture gradient as complementary pictorial depth cues. It also
  discusses the single-viewpoint assumption and perspective distortions.
- [Perspective Made Easy, Dover, ISBN 9780486404738](https://store.doverpublications.com/collections/art-instruction/products/9780486404738).
  Handbook reference verified through its publisher. The full book was not
  accessed; do not claim to have read or copied its exercises. The actionable
  rules here come from the accessible Handprint and MIT material above.

## Applying those principles to this side-scrolling game

1. Mark a working horizon in authoring coordinates and the visible soil contact
   line for every ground row. Treat the chosen horizon as an art-direction
   assumption unless measured from an actual perspective camera. A tree line
   or canopy edge is not automatically the horizon.
2. Use one consistent vertical depth convention across camera-sized views.
   For equal-height upright objects on level ground, choose scale and ground
   position together. With screen y increasing downward, a useful level-view
   check is `s = (rear_base_y - horizon_y) / (near_base_y - horizon_y)`.
   This is a simplified projection model; it is not proof that a flattened
   illustration has a calibrated camera or that every natural tree is equally tall.
3. Scale width and height together. Raising an unchanged full-size tree is not
   a depth correction. Preserve the tree's proportions, branch/root design and
   pixel treatment. Use nearest-neighbor for approved pixel-art scaling; inspect
   the resulting pixel rhythm at normal game-window size.
4. A 15000px side-scrolling strip is not one stationary wide-angle painting.
   Check local 2049x1152 world-view crops (verify current room settings first).
   Do not converge the entire scrolling room toward one screen-center point
   or distort trees at its ends. Keep the horizon/vertical scale convention
   coherent between neighboring views; describe this as stylized layered
   perspective, not a mathematically exact single-viewpoint panorama.
5. Ground textures must also recede: farther grass clumps and soil marks should
   be smaller and closer together. A second row needs visible intervening soil,
   not another oversized ground band or a raised rectangular platform.

## Root contact and overlap review

- Locate the visible roots, not the bottom of a padded sprite canvas. Confirm
  that they touch the intended soil, not sky, water or an unrelated shrub plane.
- Retain the existing root-to-soil shading and nearby foliage where possible.
  Contact shadows may be repaired only within the requested artwork scope and
  using the established light direction/palette. A shadow cannot repair a trunk
  placed above its ground surface.
- Preserve a connected tree or grove when branches overlap in flattened art.
  A cell mask that cuts a neighboring branch can create floating bark/leaf
  fragments when moved. Reject such extraction; do not call inferred masks
  recovered original layers. Obtain permission if faithful repair needs new art.
- Let nearer roots, shrubs and deadwood cover farther scenery consistently.
  Avoid alternating front/back order along a trunk, root tangencies, straight
  image boundaries, detached roots and rectangular ground patches.
- Keep the player's requested presentation: bird in front of world scenery,
  no scenery fade around the bird. A preview of this order does not mean the
  rendering code has been updated.
- Inspect the full width in camera-sized crops, especially open clearings,
  native-section joins, pond edges and room ends. A reduced panorama can hide
  defects. Record the actual crops/states inspected and remaining limitations.

## Production boundaries

Preserve the approved front-row image and pond unless their repair is requested.
Do not regenerate unrelated trees, characters, lighting or settings. Keep old
outputs as backups and record transforms, sources and edit masks. Derive any
later evening/night versions from the approved geometry with RGB-only lighting.
Do not call daytime-only exports an all-phase installation. After an authorized
game integration, compile and use local computer controls to inspect actual
movement and affected phase/clearing variants, as required by AGENTS.md.

Provide full 15000x1500 distant, near and combined PNGs, a labeled three-row
showcase and a ZIP. Label offline composites as artwork previews.

## Grounded interactables and editor previews — December 1 correction

The earlier repeated horizontal food logs occupied y1410–1450 and shared one
editor-default sprite despite runtime variants. Current types are the three
native children `obj_ForageStump_A/B/C`; they retain the common foraging parent
and now have six stable placements across y1230–1445. Check silhouette variety
and planted-height spread in both Room Editor and runtime, not only sprite IDs.

The current foreground has 18 separately layered grass/shore objects. Their
source pixels are removed from the native base and the large editor preview,
with local ground-pixel fills. Grass plus base reconstructs the original art;
these are placement-specific extractions rather than recovered original layers.
Keep dark blade interiors in masks and reject connected soil strips before import.

Walking contacts must be checked along each actual path in both directions and
across animation frames. Grass in front of feet is an occlusion cue, not proof
that the path is grounded. The corrected raccoon paths preserve x points and
speeds and place visible feet around y1259–1273 and y1280–1286; original shared
paths/animal sprites remain available unchanged. Existing food availability,
F prompt, day/death schedule and checkpoint logic are retained. Per-design
return perches use actual wood surfaces and rounded world pixels. Details,
masks and validation: `output/forest-grounding-variety-v2/`.

## Fallen-log category and animation correction — December 1

The user's correction supersedes v2's upright-stump art: food sources must be
horizontal fallen trunks matching the original `spr_ForageLog1/2/3` style.
`output/fallen-logs-motion-v3/` contains three new designs, geometry-identical
D/M/N variants and updated stable placements. Existing child/resource IDs remain
for compatibility; their names do not define the approved visible silhouette.
Food cues reuse the actual `spr_Worm1/2/3` collectibles and reddish scent.

Grass now uses native twelve-pose sprite playback with fixed planted rows; pond
motion uses localized native frames through the foreground scenery object.
These are baked cutout/ripple poses from existing pixels, not independently drawn
scene frames. Canopy shader motion and camera parallax remain separate techniques.
See `docs/background-animation-research.md` for primary sources,
evidence limits, timing, protected anchors and texture-memory tradeoffs. Update
the native frames as well as authoring sources when changing these moving areas.
