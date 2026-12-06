# Ambient scenery motion

Primary references checked December 1, 2026:

- [Kingdom's published Water.as](https://github.com/noio/kingdom/blob/master/Water.as)
  updates a displacement filter on a timer and builds a reflected scene image.
  The transferable principle is localized texture displacement at a controlled
  cadence. Applying that principle to an already painted pond does not create
  live reflections of actors or copy Kingdom's complete implementation.
- [Noel Berry's published Celeste Classic source](https://github.com/NoelFB/Celeste/blob/master/Source/PICO-8/Classic.cs),
  `smoke`: a brief sprite sequence rises, drifts and expires. This supports
  short-lived visual cues; it is not evidence about the full Celeste game's
  environmental renderer. Reuse the timing/lifecycle principle without copying
  another game's art.
- [GameMaker's grass tutorial](https://gamemaker.io/en/blog/making-fast-and-beautiful-grass)
  demonstrates vertex-buffer batching and depth ordering rather than thousands
  of blade instances. It does not itself demonstrate animated GPU wind.
  Use existing native-section batching where this project already has it.
- [sprite_get_uvs](https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Asset_Management/Sprites/Sprite_Information/sprite_get_uvs.htm):
  entries 4/5 are trimmed pixel offsets; entries 6/7 are saved width/height
  fractions. Account for that distinction before sampling a masked tree.

## Choosing and checking the effect

Animate leaves around fixed trunks/roots. Restrict pond displacement to interior
water; exclude reeds, banks, lily pads and ground. Day-derived control masks can
serve aligned D/M/N art, but inspect the actual phases. An interaction cue should
rise from the scaled prop surface, disappear when its source is depleted or
pending, and preserve the original F prompt and availability/checkpoint state.
Animation alone does not authorize pushing, dragging or drifting a food source.

Use a restrained cadence and pixel-sized displacement consistent with the art.
An existing color flipbook is distinct from geometry/alpha motion. Masked UV
displacement adds a control-texture sample and shader binding per native section;
prefer it when it preserves existing paintings and avoids independent particle
instances for every leaf. Keep the fallback and GPU state restoration explicit.

Native sections currently have one guard texel. Clamp or taper deformation before
their joins; do not sample neighboring atlas entries. Compare two animation
times at a fixed camera, then inspect camera motion separately. Assert protected
root/soil regions remain still and verify the effect is visible in the actual
game window. A source-art silhouette repair must remain hidden at every motion
sample and in every relevant clearing/lighting variant.

The December 1 implementation uses auxiliary control maps: R water, G leaves,
B local visibility, opaque A. They supplement original native art; editing an
old full panorama alone does not update its displayed control maps or strips.
Treat this as a project implementation detail, not a universal production rule.

## Frame animation correction

Read the December 1 primary-source comparison in
`docs/background-animation-research.md` for frame playback versus
cutout/deformation, procedural water and effect lifecycles. Cuphead's documented
drawn-frame workflow and Kingdom's published procedural water are different valid
production choices. Never claim to have watched a talk from its listing alone.

When frame playback is requested, inspect real sprite frames, timing, the loop
join, D/M/N geometry and fixed anchors. Baked cutout poses are not independently
hand-drawn frames. Prefer cropped moving regions over copying entire panoramas;
record texture-memory cost and disable the replaced effect to avoid double motion.
Food-source variety must preserve fallen horizontal logs, and food worms must use
the actual WormPicking sprites rather than the separate inventory/feeding icon.
