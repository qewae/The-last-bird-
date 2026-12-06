---
name: one-last-bird-cutscenes
description: Plan, storyboard, review, and prepare restrained cinematic cutscenes for One Last Bird using the actual game assets, readable film grammar, and production-ready motion notes. Use for this game's ending scenes and cutscene revisions.
---

# One Last Bird cutscene direction

Read the workspace AGENTS.md first. This project-local skill supports art and direction; it does not authorize edits to game code, rooms, event registrations, or installed resources. Apply the requested scope and disclose generated deviations. Read [research and examples](references/research.md) when explaining the film principles or choosing an unfamiliar approach.

## Establish what the audience must understand

Write the scene's dramatic change in one sentence, then identify the character's goal, discovery, attempted response, and resulting state. For the personal ending: the mother returns to feed her baby, discovers the destroyed home and motionless chick, tries to get a response, calls, and is left without an answer. Do not invent how the baby died or add an on-screen killing. This personal scene precedes the separate historical/CTA sequence; do not rewrite that sequence incidentally.

Give each shot one principal job. Add a shot only if it supplies information, changes the character's understanding, or allows a necessary emotional pause. A longer storyboard is not automatically better. An insert of the uneaten worm can connect the ending to the player's caregiving action; keep it only if food is actually present in the established story.

## Verify visual authority before drawing

Inspect current source sprites, relevant room placements, and the previous accepted panel. Use the actual adult and baby identity, nest, home tree, felled tree, and Forest room as reference authorities. Existing rough art can establish a performance without establishing final rendering quality. Do not let a gray placeholder scream sprite override the adult's black-and-white identity.

Record a continuity map: stump, trunk, crown, nest, mother's approach direction, baby's head direction, worm location, light direction, and time of day. Preserve it across shots. The nest and birds stand on the Forest room's solid green foreground land, not its decorative background water. Keep tall-tree proportions; close shots can crop the trunk or crown rather than shortening them. Prefer original pixels directly where practical. A generated approximation must remain labeled as such until checked and accepted.

## Choose shots for information and emotion

Establish geography once, then use medium shots for action and close-ups for recognition or a significant detail. Returning to a wider composition can express the changed relationship to the same space. Canvas shape stays constant while shot size and camera angle may vary. Do not make every panel a wide shot merely to match the game window.

Use a character's look to motivate a reveal. Preserve the mother-to-nest screen direction and vertical eyeline through close-ups; cross the action axis only with a clear re-establishing view or deliberate, explained purpose. Cut when attention or understanding changes. Avoid nearly identical successive compositions that read as accidental jump cuts.

For the baby ending, consider withholding the clear baby close-up until the mother's stop and look have registered. A failed gentle nudge is more specific than immediately cutting from arrival to a prolonged scream. The final call should have an anticipation pose, a brief peak, and a visible release into stillness. These are directing choices to test, not universal rules for all grief scenes.

## Time and sound are part of the storyboard

For every shot, specify its purpose, framing, screen direction, proposed duration, action start/end, sound, optional text, and transition. Durations are animatic starting points, not measured optimal values. Test whether the discovery is legible without narration and whether the pause after the nudge is long enough to perceive no response.

Use sound sparingly: established forest ambience, a soft landing/nest contact, the existing call if appropriate, then space without an answering baby. No unrequested new voice-over, death sound, melodramatic impact, or copied film score. If using music, leave room for the call and its aftermath. Keep the separate historical text editable and unchanged unless asked to revise it.

For player-paced scenes, list suggested dwell times without imposing new input locks. Preserve current click/skip behavior unless implementation is explicitly requested. Do not make the player click to cause a distressing action; progression and performance should be distinguishable.

## Limited motion with readable silhouettes

Choose one dominant moving subject per emotional beat. Plan separate mother, baby/nest, foreground, and background layers when implementation is requested. Use existing animation frames where suitable. Never move the dead baby with idle breathing, blinking, parallax drift, or a shared shake transform.

Keep the camera stable during the call. A short mother-only tremble can express effort; endless random shaking risks looking like a bug or comic loop. Suggested starting study: grounded feet, a small head/upper-body tremble during a brief call, then an eased release. Treat amplitude, frequency, and duration as tunable art direction. Preserve the original silhouette instead of rubbery stretching or generative frame-to-frame anatomy changes. Pivot actual wing/head poses where practical rather than scaling the whole bird.

For pixel art, preview motion at the intended display scale, keep offsets aligned to the chosen pixel grid, and avoid excessive repeated zooms that produce crawling edges. An optional slow push-in belongs on a recognition beat; movement is not required in every shot. Include a reduced-motion version in the implementation plan, with stable camera and readable held poses.

## Deliver and review

- Verify the current target window/view before exporting. GameEnd_Final was 1366x768 when checked on 2026-10-31. Export individual panels for that canvas, not merely a widescreen contact sheet. Account for any narration band without changing the renderer to fit art.
- Deliver a numbered review sheet, separate panels, a shot/timing table, generation prompts and reference roles, and a short fidelity review. Keep clean artwork separate from production labels and narration.
- Check geography, eyelines, worm placement, baby pose, animal markings/scale, trunk/canopy proportions, light continuity, panel dimensions, and essential action within safe bounds.
- Keep recoverable earlier versions. Label native source resolution and any enlargement honestly; upscaling does not add detail.
- Distinguish a static storyboard, an animatic preview, and installed gameplay animation. Do not call a PNG sheet animated or claim a compile/playtest from file inspection.
