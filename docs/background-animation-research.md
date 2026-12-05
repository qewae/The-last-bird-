# Background animation research and chosen techniques

Reviewed December 1, 2026. These are accessible primary documents and published
source, not a claim to have watched a complete conference recording or read a
paywalled handbook. No other game's artwork is copied.

## What the sources establish

| Primary source | Verified evidence | Application here |
| --- | --- | --- |
| [Unity / StudioMDHR: Cuphead](https://unity.com/made-with-unity/cuphead) | The case study describes penciling/inking individual frames, coloring digitally, and playing animation at 24 fps while gameplay runs at 60 fps. | Artwork playback cadence can differ from gameplay updates. Frame animation is a deliberate art process, not a synonym for all motion. |
| [GDC: Jake Clark, Cuphead Process and Philosophy](https://www.gdcvault.com/play/1024315/Animation-Bootcamp-Cuphead-Process-and) | The accessible session entry identifies the artist, studio and hand-drawn production topic. | Useful further training reference. The video itself was not reviewed; detailed advice is not attributed to it. |
| [noio: original Kingdom Water.as](https://github.com/noio/kingdom/blob/master/Water.as) | `draw()` updates a Perlin displacement map after a timer threshold of 0.1 seconds, flips/copies the camera buffer, and applies the filter to water. | A shipped 2D game's water can use procedural displacement, rather than separately drawn full backgrounds. This is the original published Flash implementation, not evidence about every later Kingdom game. |
| [Noel Berry: Celeste Classic source](https://github.com/NoelFB/Celeste/blob/master/Source/PICO-8/Classic.cs) | `smoke` initializes a small upward/lateral velocity, advances its sprite index, then destroys itself after the last pose. | Short, staggered cues need a start, travel, dissipation and expiry. This source describes Classic, not modern Celeste's entire renderer. |
| [GameMaker: Sprite Editor / Image Editor](https://manual.gamemaker.io/lts/en/The_Asset_Editors/Image_Editor.htm) | Supports multiple frames, onion skinning, frame ordering, preview loops and playback-speed units. Editor ping-pong preview alone does not implement runtime ping-pong. | Store all loop poses as native sprite frames, with an explicit return half; review loop boundaries and source-pixel fidelity. |
| [GameMaker: sprite_set_speed](https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Asset_Management/Sprites/Sprite_Manipulation/sprite_set_speed.htm) | Frames per second and frames per game frame are distinct units; instance speed scales the asset's configured speed. | Native assets are authored at 8 fps; draw-time phase selection uses an explicit 125 ms cadence so lighting switches do not restart the animation. |
| [GameMaker: Making Fast & Beautiful Grass](https://gamemaker.io/en/blog/making-fast-and-beautiful-grass) | Demonstrates vertex-buffer batching and depth ordering, using a sprite-frame selection for grass variety. | Avoid an object per blade. Our 18 existing clump objects remain independently layerable. This tutorial does **not** itself demonstrate animated GPU wind; the previous skill wording overstated it. |

## Decision for One Last Bird

Use a hybrid. Frame-by-frame playback is appropriate for small grass clumps,
localized pond ripples and clear effect silhouettes. Shader/deformation animation
is also an established technique; replacing a whole 15000x1500 scene with twelve
frames would require about 1.08 GB of uncompressed RGBA per phase before mipmaps,
texture padding or the middle row (15000×1500×4×12). Cropped sprite loops keep
the cost proportional to the moving region.

The new grass loop is twelve **baked cutout poses** made from existing source
pixels, not twelve independently hand-drawn pictures and not AI-redrawn grass.
An eased sequence moves tips 0,1,2,3,2,1,0,-1,-2,-3,-2,-1 pixels; the bottom
24 padded rows stay identical. Each clump has an offset phase. D/M/N use the
same pose geometry and their exact current phase pixels. Grass draws its native
frame directly, without its old runtime deformation shader.

The pond loop contains twelve pre-rendered ripple poses sampled only from its
existing painted water. An eroded water mask excludes banks and pads, and
sampling cannot leave that mask. Frame zero reproduces the original water. Its
native phase sprites draw through the existing world-anchored foreground owner;
the old water-displacement term is disabled to prevent double animation.
Decorative canopy wind, distant color poses and intentional camera parallax
retain their current mechanisms. They are not described as hand-drawn animation.

Food logs remain static grounded solids. Reddish scent rises and dissipates at
the existing stepped cadence; three complete, phase-correct `spr_Worm1/2/3`
images move slightly on the sampled log surface. These are the actual collectible
sprites, which each have one source frame. Their cue movement is cutout motion,
not a newly drawn worm walk cycle. F, depletion, food state and return perches
remain the existing interaction system.

Eight fps / twelve poses is a project art-direction choice, not a rule from
Cuphead, Kingdom or GameMaker. Check normal-size motion, first/last transitions,
fixed ground contacts, D/M/N alignment, clearing stages and camera travel before
calling this installed and verified. Frame playback by itself does not guarantee
convincing motion; pose spacing, readable arcs and protected anchors matter.
