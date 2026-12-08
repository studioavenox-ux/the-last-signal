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

---

## 9. Mission 03B — QA defect repair

Hermes's original findings (APEX, as stated in the M03B brief; no Gmail copy on the connected mailbox):

1. `tests/runtime_smoke.gd` `laid_bounds()` failed railway x/z/y assertions after M03.
2. Gate/entrance collision still needed runtime proof, not name-only source checks.
3. Repeated `ERROR: Parameter "t" is null` during headless import with the dummy renderer.

### 9.1 Railway smoke mismatch — root cause

`LAID_TRACK` is **world-space** metres of each module on Platform 03 (same numbers as `tests/test_railway.py`). `laid_bounds()` transformed each mesh AABB into the **track wrapper's local space** via `track.global_transform.affine_inverse() * (mesh.global_transform * mesh.get_aabb())`. After `_rebase()` that local box is about 1×0.1×4 m around the origin, so it cannot match world x 6.6–9.4 / z −33.6–0. **The railway placement was not shown to be wrong.** Gauge, scale, piece order, bed, and train alignment were not changed in M03B.

### 9.2 Test-harness repair

`laid_bounds()` now unions `mesh.global_transform * mesh.get_aabb()` (world AABBs) and still compares them to the existing `LAID_TRACK` table. Offline guard: `test_dressing.DressingTests.test_railway_smoke_compares_world_space_bounds`.

### 9.3 Collision verification

Preserved: named `CollisionShape3D`, type search in `unlock_door()`, `set_deferred("disabled", true)`.

Smoke now waits two frames after unlock (deferred disable) and calls `require_unlocked()` which asserts `collision_layer == 0`, `shape.disabled`, and `visible == false` on both the Platform Three gate and the sealed entrance. Raycast-not-hitting-the-gate remains.

This still needs a Godot run on APEX to prove physics.

### 9.4 Renderer investigation (`Parameter "t" is null`)

Could not reproduce here: Godot is still absent.

Upstream evidence matching the exact dummy-renderer stack:

- Godot issue [#108994](https://github.com/godotengine/godot/issues/108994): GLTF/3D scene headless import calls `texture->get_image()` → `RendererDummy::TextureStorage::texture_2d_get` → `ERROR: Parameter "t" is null.` Reproduced in **4.4.1-stable** (the README-recommended version). Introduced by editor cache-image generation (#96544). Not reproduced in 4.3.stable. Fixed later in #109116.
- Related: dummy `texture_owner` is not thread-safe under `--headless` ([#124139](https://github.com/godotengine/godot/issues/124139)).

**Classification:** engine dummy-renderer limitation on Godot 4.4.x headless GLTF import, not a missing project colormap (those URIs resolve on disk) and not a reason to delete Kenney GLBs. Do not suppress the error. Hermes should confirm import still finishes and `.godot/imported` exists for the GLBs; if 4.4.1 is required, treat the ERROR as known-engine until a patched editor is used.

### 9.5 Regression results (this worker)

```
python3 -m unittest discover -s tests -v
# Ran 43 tests in 0.086s  OK

godot --headless --path . --editor --quit
# not run — godot not on PATH; GitHub release CDN 302 to objects.githubusercontent.com

godot --headless --path . --script res://tests/runtime_smoke.gd
# not run — same
```

M03 is still **not accepted**. Hermes must re-run smoke on APEX.
