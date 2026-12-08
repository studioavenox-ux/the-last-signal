# Mission 03 — Nirva Halt environment art report

| Field | Value |
| --- | --- |
| Status | **PARTIALLY COMPLETE** |
| Branch | `arena/5162e7d4-the-last-signal` |
| Canonical story | Nirva Halt / Aarav / Rohan — unchanged |
| Godot | Not available on this worker (see M02) |
| Hermes / APEX | Not run from this session |

Implementation of dressing, materials, lighting, curated CC0 props, and the gate collision lookup is in source. Engine import, screenshots, FPS, and Hermes acceptance are **not** claimed.

---

## 1. What shipped

- Visual dressing layered on the existing procedural station (`dress_environment` in `scripts/station_builder.gd`).
- Material library: wet floor, faded teal plaster, rust, wood, moss, glass, rail steel, navy rain.
- Moonlight (`DirectionalLight3D`, no shadows) + denser Compatibility fog (on mobile too).
- CPU rain (70 particles).
- Curated Kenney Train / Building / Factory / Furniture GLBs, all reskinned, **no collision**.
- Kenney diesel + city car parented to existing `DistantTrain` (tween unchanged). Box silhouette hidden if both cars load.
- Named `CollisionShape3D` on interactables; `unlock_door()` also searches by type.
- Train look-at target x 8.1 → 8.0 (track centreline).
- Docs: asset inventory, art direction, license register update.

Interactable transforms, puzzle order `3 → 1 → 2`, chapter flags, HUD, and audio scripts were not redesigned.

## 2. Collision defect (M02 handoff)

`object()` created a `CollisionShape3D` without setting `name`. `unlock_door()` used `get_node("CollisionShape3D")`, which fails if Godot assigned `@CollisionShape3D@N`.

Fix:

- `scripts/station_builder.gd` `object()`: `shape.name = "CollisionShape3D"`
- `scripts/game.gd` `unlock_door()`: `get_node_or_null` then `find_children` by class
- `tests/runtime_smoke.gd` and `tests/test_project.py` / `tests/test_dressing.py` guard the name

Not proven in Godot here.

## 3. Tests actually executed

```
python3 -m unittest discover -s tests -v
# Ran 42 tests in 0.059s  OK
```

```
godot --headless --path . --editor --quit          # not run — godot missing
godot --headless --path . --script res://tests/runtime_smoke.gd  # not run
gdparse / gdlint                                   # not run — gdtoolkit missing
```

## 4. Performance (not measured on a device)

Do not read this as an FPS claim.

| Item | Note |
| --- | --- |
| Dynamic lights | 4 Omni + 1 Directional, all `shadow_enabled = false` |
| Rain | 70 CPU particles, 12 mm streaks |
| Kit props | Visual instances, material_override, shadows/GI off |
| Wear maps | 64 × 64 generated |
| Colormaps | 512 × 512 on disk, not sampled |
| Railway | Unchanged 3 modules + parapet MultiMesh |

Triangle totals after import need Hermes to read from the running scene.

## 5. Screenshots

**None.** No Godot window, no APEX capture. Do not treat generated concept art as in-game frames.

Hermes should shoot: exterior/entrance, waiting room, Platform 03, Train 03, maintenance, night lighting (pre/post power).

## 6. Hermes handoff

Please validate on APEX with Godot 4.3+ / 4.4.1:

1. Import; confirm no missing `Textures/colormap.png` on new GLBs.
2. `godot --headless --path . --script res://tests/runtime_smoke.gd`
3. Play the four-chapter route; confirm logbook, board, monitor, transcript, memo, switches, gate, phone, cut-off.
4. Confirm gate and entrance actually uncollide when hidden.
5. Confirm dressing does not block the capsule (kit props have no physics; watch visual overlap at the electrical wall).
6. Capture the six screenshots above.
7. Note draw calls / tris / hitching on the i5-1235U if possible.

Do not edit gameplay to “match” screenshots without filing a defect.

## 7. Remaining defects and limitations

| Item | Status |
| --- | --- |
| Godot import / smoke | Unverified |
| Visual quality vs Friday's bar | Needs art review — still a dressed blockout, not photoreal |
| Kenney furniture scale | Fans/lamps scaled; benches remain procedural slats |
| Train is still a toy-kit diesel, not a specific ICF rake | Intentional within CC0 budget |
| Rain / fog on low-end Android | Unprofiled |
| `border.glb` / `wall-corner.glb` | Still unused |
| M02 engine validation | Still blocked |

## 8. Files touched (implementation)

- `scripts/station_builder.gd`, `scripts/game.gd`
- `tests/runtime_smoke.gd`, `tests/test_project.py`, `tests/test_dressing.py`
- `kenney/train/`, `kenney/factory/`, `kenney/furniture/`, extra building GLBs
- `Textures/colormap.png`, `kenney/Textures/colormap.png`
- `docs/ASSETS.md`, `docs/MISSION_03_*.md`, `docs/NIRVA_HALT_ART_DIRECTION.md`, `kenney/README.md`
