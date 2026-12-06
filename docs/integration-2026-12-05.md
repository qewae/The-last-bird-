# Combined game source — December 5, 2026

The intended GameMaker project is `the-last-brid/BLANK GAME_1.yyp`.
This integration preserves GitHub `9d89591` (including the new wetland backgrounds,
wind rendering, Day 1 startup and Day 7 clearing selection) and incorporates:

- `cdb411c`: hunter overhead aiming bar removed; existing locked aim and delayed shot retained.
- `cb1df2f`: frog Day 3, neighbour bird Day 4, alligator Day 6 instance death-day overrides.
- `bac5e74`: approved renewed death artwork and matching D/M/N variants, separate stationary-raccoon corpse resources, and bear Day 6 state selection.

The project resource list was merged as the exact union of both versions.
All other incoming background blobs and approved local implementation blobs were
preserved byte-for-byte in Git. Separate historical project copies were not synchronized.
Generated builds, caches and private test controllers are outside this repository.

Validation of this combined source:

- 16,329 source/resource/preservation checks passed; 1,741 resource references and 2,311 sprite frames checked.
- GameMaker Windows VM compile and package succeeded with runtime 2024.14.4.268 (83 production objects).
- An isolated test snapshot passed 201 engine assertions across 54 animal alive/dead/phase cases. Its extra controller and safety guards are absent from production.
- Normal Menu-to-Forest/tutorial startup observed in the actual production executable.
- Actual-window review: ten overlapping 2049x1152 views across the Day 2 daytime route, selected D/M/N views, Day 3/5/7 clearing stages, and selected animal/pond states.

This is targeted integration validation, not a full story/difficulty/foraging
playthrough. Existing neighbour/squirrel visibility, the frog's elevated corpse
anchor, and foreground stump occlusion remain review limits. A decorative stump
is visible under the bear in the inspected layout. No incidental layout redesign
was applied as part of merging. The new backgrounds may need a separate animal
placement/ground-contact pass.