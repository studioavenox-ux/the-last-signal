# Mission 01 — Repository Recovery & Baseline Audit

| Field | Value |
| --- | --- |
| Project | THE LAST SIGNAL |
| Studio | AVENOX |
| Mission | M01 Repository Recovery & Baseline Audit |
| Audit date | 2026-12-08 (UTC) |
| Auditor | Arena engineering agent |
| Working branch | `arena/5162e7d4-the-last-signal` |
| Baseline (`origin/main` HEAD) | `3172ebf566d9b83a311dd7697a776ecd98e82c04` |

This report is an evidence-based inventory of the repository as it exists on `origin/main`. It does not modify gameplay, scenes, assets, or project settings. Claims are backed by repository files, Git/GitHub metadata, or commands actually executed in this environment. **Godot was not present; nothing in this report is an in-engine or on-device pass.**

---

## 1. Executive summary

THE LAST SIGNAL on `main` is a **Godot 4.3 GDScript prototype** of a four-chapter first-person thriller at fictional **Nirva Halt**. Aarav Sen searches for his missing brother **Rohan**. The playable loop is implemented in source: title → four chapters of evidence → switch puzzle `3 → 1 → 2` → Platform Three gate → phone → train arrival → PA cut-off → ending → Play Again.

The station is built at runtime from primitive meshes plus three Kenney Train Kit railway modules and a Building Kit parapet. Desktop WASD/mouse and Android touch HUD exist in code. Offline Python tests **pass (38/38)**. `gdparse`, `gdlint`, Godot, JDK, Android SDK, ADB, and export templates are **not installed** here.

**This is not a verified playable Android game.** There is no `.godot/` import cache, no `export_presets.cfg` on `main`, no APK, and no engine or device run in this audit (nor, per prior PR text, in the PRs that produced `main`).

A second, unmerged branch `origin/arena/3cc74e89-the-last-signal` contains a **divergent rewrite** (Raatpur Junction / Kabir, Godot 4.7, autoloads, export preset, Godot test suite). It is 3 commits ahead of `main` and 10 behind. **Do not merge it.** Harvest selected ideas only after M02 validates the canonical `main` loop.

**Mission 01 status: COMPLETE** — baseline SHA recorded, architecture and gameplay inventoried, available tests run, production blockers prioritized, this report committed on the assigned development branch.

---

## 2. Repository baseline and commit SHA

| Item | Value |
| --- | --- |
| Remote | `https://github.com/studioavenox-ux/the-last-signal.git` |
| Default branch | `main` (`gh repo view` → `defaultBranchRef.name`) |
| `origin/main` / `origin/HEAD` | `3172ebf566d9b83a311dd7697a776ecd98e82c04` |
| Subject | `Merge pull request #3 from studioavenox-ux/arena/46179ce5-the-last-signal` |
| Author / date | Avenox Studio, 2026-10-14 17:39:08 +0530 |
| Last GitHub push | 2026-10-14T12:09:08Z |
| Audit working branch | `arena/5162e7d4-the-last-signal` at the same SHA before this report |
| Visibility | Public (`isPrivate: false`) |
| Releases | none |
| Issues | none |
| Open PRs | none |

**Audit baseline SHA (use this for all subsequent missions):**

```
3172ebf566d9b83a311dd7697a776ecd98e82c04
```

Working tree at audit start: clean, on `arena/5162e7d4-the-last-signal`, identical to `origin/main`.

---

## 3. Git branch and PR inventory

### 3.1 Remote heads (after `git fetch origin 'refs/heads/*:refs/remotes/origin/*'`)

| Ref | SHA | vs `origin/main` | Notes |
| --- | --- | --- | --- |
| `origin/main` | `3172ebf566d9b83a311dd7697a776ecd98e82c04` | — | Canonical baseline |
| `origin/arena/46179ce5-the-last-signal` | `94608c063f42a0ce694a5cc76aeb9532700a548c` | 0 ahead / 1 behind | PR #3 head; behind only the merge commit |
| `origin/arena/7b86397b-the-last-signal` | `ef51b68bb63ecdff21c05bc1a8641b18643d996a` | 0 ahead / 4 behind | PR #2 head; fully merged |
| `origin/arena/9d8a4a28-the-last-signal` | `06c9f288453b0f4213f88b2a1a02b455c91f1517` | 0 ahead / 9 behind | PR #1 head; fully merged |
| `origin/arena/3cc74e89-the-last-signal` | `230e8b412155c2484faf1ae3e18043de735c07d2` | **3 ahead / 10 behind** | **Unmerged parallel prototype** |

Merge-base of `3cc74e89` and `main` is the initial commit `10c58c36e2e083d8b07910d787d81a8c641a7bbf`. The two lines share almost no game files.

### 3.2 `main` first-parent history

```
3172ebf Merge pull request #3 from studioavenox-ux/arena/46179ce5-the-last-signal
302af3e Merge pull request #2 from studioavenox-ux/arena/7b86397b-the-last-signal
b40c8c0 Add files via upload
c2bdaed Add files via upload
71b5881 Create README.md
7c3f92f Merge pull request #1 from studioavenox-ux/arena/9d8a4a28-the-last-signal
10c58c3 Initial commit
```

Authors across `--all`: studioavenox-ux (7), Avenox Studio (6), arena-ai-coding-agent[bot] (1).

### 3.3 Pull requests (`gh pr list --state all`)

| # | Title | Head | State | Merged |
| --- | --- | --- | --- | --- |
| 1 | Build THE LAST SIGNAL Godot 4 thriller game foundation | `arena/9d8a4a28-the-last-signal` | MERGED | 2026-10-11T02:41:15Z |
| 2 | Lay the Kenney Train Kit railway along Platform 03, add a Building Kit parapet | `arena/7b86397b-the-last-signal` | MERGED | 2026-10-11T08:12:53Z |
| 3 | Add editor-openable station preview | `arena/46179ce5-the-last-signal` | MERGED | 2026-10-14T12:09:08Z |

Every PR body states Godot was unavailable and `tests/runtime_smoke.gd` was **not** executed. PR #3 claimed 38 Python tests — reproduced in this audit.

### 3.4 Unmerged work on `origin/arena/3cc74e89-the-last-signal`

Unique commits (not on `main`):

| SHA | Subject |
| --- | --- |
| `1ea8e84af58dae11397e699195ab3597835f1bde` | Add playable prototype: THE LAST SIGNAL - Mission 001 |
| `fc884304e4f30835054543bf95b74c5e93de40f4` | Fix objective regression when rushing to the platform; stop hum on restart |
| `230e8b412155c2484faf1ae3e18043de735c07d2` | docs: use measured draw-call and light counts in the performance budget |

Diffstat vs `main`: **129 files, +8768 / −1**. It is a different game skeleton, not a patch on current `main`.

| Dimension | `main` (canonical) | `3cc74e89` (unmerged) |
| --- | --- | --- |
| Engine feature tag | `4.3` + Mobile + GL Compatibility | `4.7` + GL Compatibility |
| Main scene | `res://scenes/main.tscn` | `res://scenes/main/title_screen.tscn` |
| Station / brother | Nirva Halt / Rohan | Raatpur Junction / Kabir |
| Architecture | Runtime-built Node3D in `game.gd` | Autoloads, packed scenes, Jolt (README), events |
| Chapters | Four named chapters in `game.gd` | Short 5–10 min vertical slice |
| Export preset | Absent (gitignored) | `export_presets.cfg` present (`com.avenoxgames.thelastsignal`) |
| Tests | Python + unused `runtime_smoke.gd` | Godot GDScript suite (`tests/run_tests.gd`, 410 checks claimed) |
| Kenney railway | Three `.glb` modules on Platform 03 | No imported railway (procedural boxes) |

**Decision recorded:** do not merge, cherry-pick, or replace `main` with this branch. It is useful as a **reference** for Android export, safe-area HUD, back-button handling, gamepad, pause-on-focus, and threaded audio — after M02 locks the canonical design.

### 3.5 Uncommitted / untracked files (audit start)

`git status`: clean. `tests/__pycache__/` appeared after Python tests and is gitignored.

---

## 4. Project architecture

### 4.1 Tree (38 tracked files on `origin/main`)

```
project.godot
scenes/main.tscn                          # gameplay entry
scenes/station_preview.tscn               # editor-only station view
scripts/game.gd                           # story, puzzle, train, ending
scripts/player.gd                         # CharacterBody3D + camera + ray
scripts/interactable.gd                   # StaticBody3D ray target
scripts/station_builder.gd                # procedural station + railway
scripts/story_text.gd                     # all narrative strings
scripts/ambient_audio.gd                  # AudioStreamGenerator bed
scripts/editor/station_preview.gd         # @tool preview camera
scripts/ui/game_hud.gd                    # title, HUD, journal, pause, settings, ending
scripts/ui/look_zone.gd                   # right-side touch look
scripts/ui/touch_joystick.gd              # left analogue stick
audio/README.md
docs/ASSETS.md
tests/runtime_smoke.gd                    # Godot-only; never run here
tests/test_*.py
railroad-*.glb                            # Kenney Train Kit 1.1 (CC0)
kenney/*.glb                              # Kenney Building Kit 1.0 (CC0)
Textures/colormap.png                     # 64×64 / 260-byte placeholder
kenney/Textures/colormap.png              # same placeholder
```

No `export_presets.cfg`, no `icon`, no autoloads, no `.godot/`, no recorded audio, no Android `android/` folder.

### 4.2 Engine configuration (`project.godot`)

| Setting | Value | Lines |
| --- | --- | --- |
| `config_version` | 5 (Godot 4) | 2 |
| Name | `THE LAST SIGNAL` | 5 |
| Main scene | `res://scenes/main.tscn` | 6 |
| Features | `4.3`, `GL Compatibility`, `Mobile` | 7 |
| Viewport | 1280×720, `canvas_items` stretch | 10–14 |
| Handheld orientation | `0` (`SCREEN_LANDSCAPE`) | 15 |
| Renderer | `gl_compatibility` (desktop + mobile) | 18–19 |
| VRAM compression | `import_etc2_astc=true` | 23 |
| Gravity | 16.0 | 27 |
| Input map | WASD/arrows, E, J, Esc (compact `Object(InputEventKey,…)`) | 30–36 |

Missing from `project.godot` (confirmed by file contents): `config/icon`, `config/version`, `config/quit_on_go_back`, autoloads, audio bus layout, gamepad events, Android feature tags beyond `Mobile`.

### 4.3 Runtime object graph

`scenes/main.tscn` is a 6-line `Node3D` with `scripts/game.gd`. `_ready()` (`game.gd:34–57`):

1. `StationBuilder.new().build(self)` → child `NirvaHalt` plus interactables, lights, railway.
2. `PlayerController` (`scripts/player.gd`) named `Aarav` at `(0, 0.08, 8.7)`.
3. `Hud` (`scripts/ui/game_hud.gd`) CanvasLayer.
4. `AmbientAudio` (`scripts/ambient_audio.gd`).
5. `load_settings()` from `user://settings.cfg`.

`scenes/station_preview.tscn` uses `@tool` `scripts/editor/station_preview.gd` to call the **same** builder and add `PreviewCamera`. It is not the F5 main scene (`test_editor_preview.py` guards this).

### 4.4 System roles and dependencies

| System | Primary file(s) | Depends on | Role |
| --- | --- | --- | --- |
| Game director | `scripts/game.gd` | builder, player, HUD, audio, story | State machine: title / playing / reading / paused / settings / reveal / ending |
| Station | `scripts/station_builder.gd` | `interactable.gd`, `railroad-*.glb`, `kenney/wall-low.glb` | Geometry, collisions, interactables, 4 OmniLights, train mesh |
| Player | `scripts/player.gd` | input map, HUD touch vector | Walk, look, raycast 3.3 m, `activate()` on parent |
| Interactable | `scripts/interactable.gd` | none | `kind`, `key`, `caption`, `enabled`, `prompt()` |
| Story copy | `scripts/story_text.gd` | none | INTRO, LOGBOOK, TIMETABLE, FEED, TRANSCRIPT, MEMO, PASSENGERS, CALL, ENDING |
| HUD / menus | `scripts/ui/game_hud.gd` | joystick, look zone | All overlays built in code (no `.tscn` UI) |
| Touch | `touch_joystick.gd`, `look_zone.gd` | DisplayServer / `mobile` feature | Shown when touchscreen or mobile |
| Audio | `ambient_audio.gd` | none | Rain-like noise, hum, chirp, footsteps on one generator |
| Editor preview | `scripts/editor/station_preview.gd` | builder | `@tool` station + camera |
| Offline tests | `tests/test_*.py` | source + `.glb` bytes | Structure, walkability grid, railway maths, empty-block scan |
| Engine smoke | `tests/runtime_smoke.gd` | Godot SceneTree | Preview + scripted four-chapter route |

### 4.5 Collision layers (from source)

| Actor | Layer | Mask | Evidence |
| --- | --- | --- | --- |
| Player | 4 | 3 (walls + interactables) | `player.gd:26–27` |
| Interactables | 2 | 0 | `station_builder.gd` `object()` |
| Solid boxes | default 1 | default | `box()` does not set layer |
| Ray | — | 3 | `player.gd:35`, length 3.3 m |

Imported railway meshes have **no collision** (visual only). Track bed box at `(8, -0.15, -6.5)` size `(4, 0.3, 13)` is solid.

---

## 5. Existing feature inventory

| Feature | Source location | Inventory |
| --- | --- | --- |
| Title screen | `game_hud.gd` `_ready` | BEGIN + SETTINGS |
| Four-chapter route | `game.gd` `update_objective` | Ch1 logbook/board → Ch2 monitor/transcript → Ch3 memo/puzzle/list → Ch4 gate/phone/cut-off |
| Evidence journal | `game.gd` `journal_text` / J / NOTES | Collected notes only |
| Switch puzzle | `ORDER := ["3","1","2"]` | Wrong order resets; `BREAKER TRIPPED` |
| Gate lock | `activate` `"door"` | Requires `puzzle_solved` and `list_read` |
| Train tween | `start_arrival` | z −16 → 0 over 8 s; reverse on cut-off |
| Ending + replay | `cut_announcement`, `show_end`, PLAY AGAIN → `reload_current_scene` | |
| Settings persistence | `user://settings.cfg` | Volume + look scale only |
| Progress save | — | **Absent** (README also states this) |
| Procedural audio | `ambient_audio.gd` | No audio files loaded |
| Kenney railway | `railway()` | 3 modules, scale 2.8, 33.6 m run |
| Building kit parapet | `parapet()` | `wall-low` × 6 MultiMesh |
| Other Kenney GLBs | `kenney/*.glb` | Present, **not instanced** |
| Editor station preview | `station_preview.tscn` | `@tool` |
| Android export | — | **Absent on main** |
| Localization | — | **Absent** |
| Accessibility extras | documents are text | No TTS, no colorblind modes, no invert-Y |
| Gamepad | — | **Absent on main** |
| Flashlight | — | **Absent on main** |
| Credits / how-to-play | — | **Absent** (copy lives in README) |

---

## 6. Gameplay implementation audit

Classification key:

- **IMPLEMENTED** — complete source path exists for the described feature.
- **PARTIALLY IMPLEMENTED** — some of the feature exists; important pieces are missing or stubbed.
- **MISSING** — not present on `main`.
- **UNVERIFIED** — cannot be confirmed without Godot/device. Used when source is insufficient or engine-dependent.

**Global runtime status:** every IMPLEMENTED item is **engine-unverified**. Python tests do not move a CharacterBody3D or render a frame.

| Feature | Classification | Evidence | Gaps |
| --- | --- | --- | --- |
| First-person player controller | IMPLEMENTED | `player.gd` extends `CharacterBody3D`; capsule r=0.32 h=1.7; camera FOV 72 at y=1.55 | Never run in Godot |
| Movement and camera | IMPLEMENTED | `_physics_process` WASD + touch; mouse look when captured; gravity 16 | `look_at` on the body during train arrival (`game.gd:264`) may yaw the capsule unexpectedly — unverified |
| Desktop controls | IMPLEMENTED (bindings UNVERIFIED) | Input map + `InputEventMouseMotion` | Compact `Object(InputEventKey,"physical_keycode":…)` form in `project.godot:30–36` has not been loaded by Godot |
| Android touch controls | IMPLEMENTED | Joystick + look zone + INTERACT; visibility `is_touchscreen_available() or mobile` (`game_hud.gd:100`) | No device run; no safe-area / notch; look zone vs HUD overlap untested |
| Interaction / raycast | IMPLEMENTED | `RayCast3D` 3.3 m, mask 3; `interact()` → `game.activate` | Smoke test would check gate collider; not executed |
| Station environment builder | IMPLEMENTED | `station_builder.gd` `build()` ~609 lines; concourse, waiting, maintenance, platform, canopy, furniture, signs | Visual quality and draw-call counts not measured in-engine |
| Collision and physics | PARTIALLY IMPLEMENTED | Solid `box()` StaticBody3D; gate disable on unlock; 2D grid walkability tests pass | No NavigationMesh; imported track has no collision; Python grid is an approximation (`test_navigation.py` header) |
| Interactable objects | IMPLEMENTED | 9 named `object()` targets + 3 switches in a loop | Physical blocking of the player by document colliders untested |
| Evidence journal | IMPLEMENTED | `journal_text()` concatenates discovered flags | Content only updates after reads |
| Story progression | IMPLEMENTED | Boolean flags + `update_objective()` | No persistence across process death |
| Four-chapter sequence | IMPLEMENTED | Chapter titles in `update_objective`; intro via `Story.INTRO` | Playtime 10–20 min **not measured** |
| Switch puzzle + reset | IMPLEMENTED | `activate_switch`; wrong key clears `sequence` and indicators | Runtime_smoke would try `1` then `3,1,2`; not run |
| Monitor + passenger list | IMPLEMENTED | Pre-power `Story.FEED`; post-power `Story.PASSENGERS`, figure hidden, screen text `PASSENGERS 2014 / OPEN` | Visual monitor figure never rendered here |
| Platform Three gate | IMPLEMENTED | Walls leave ~2.3 m opening; gate 2.25 m; cannot squeeze (0.025 m gap vs 0.32 radius) | Physics confirmation missing; 2D audit says platform unreachable until open |
| Phone interaction | IMPLEMENTED | Disabled until `open_gate`; reads `Story.CALL`; starts arrival on document close | |
| Train arrival | IMPLEMENTED | Hidden train shown; tween; override enabled; forced look toward `(8.1, y, -10.4)` | Train recentred to x=8.0; look target still 8.1. Visual silhouette only |
| Announcement cut-off | IMPLEMENTED | `cut_announcement` kills tween, retreats train, dims lights, unlocks entrance, 6 s delay, ending | Timer path not executed |
| Ending and replay | IMPLEMENTED | `ui.show_end(Story.ENDING)`; PLAY AGAIN / pause RESTART reload scene | Settings survive via `user://`; story flags do not |
| Pause and settings | IMPLEMENTED | Pause/resume; volume 0–1; look 0.5–1.7; saved | No invert-Y, no touch toggle, no pause-on-focus-loss, Android Back likely quits (default `quit_on_go_back`) |
| Audio system | PARTIALLY IMPLEMENTED | Generator 22050 Hz filled on `_process`; volume slider | No voice, no bus layout, synthesis on main thread, never heard |

Interactable catalogue (from `object()` call sites in `station_builder.gd`):

| kind | key | caption | Initial `enabled` |
| --- | --- | --- | --- |
| entrance | entrance | Sealed entrance | true (unlocks at ending) |
| door | platform | Platform Three gate | true |
| document | logbook | Station logbook | true |
| monitor | security | Security monitor | true |
| document | timetable | Departure board | true |
| document | transcript | Operator transcript | true |
| switch | 1/2/3 | Switch N | true (loop) |
| document | maintenance | Maintenance memo | true |
| phone | rohan | Ringing service phone | **false** until gate opens |
| override | speaker | Emergency announcement cut-off | **false** until arrival |

Puzzle order is source-confirmed: `const ORDER := ["3", "1", "2"]` (`game.gd:9`) matching memo LAMP=3, BELL=1, LINE=2 (`story_text.gd` MEMO).

---

## 7. Technical quality audit

### 7.1 GDScript / API

| Topic | Finding | Location | Confirmed? |
| --- | --- | --- | --- |
| Empty block bodies | Offline scanner found none | `tests/test_gdscript_blocks.py` passed | Confirmed offline |
| Builtin shadowing | `sign` / `seed` / `layer` renamed | `station_builder.gd` `sign_label`, `texture_seed`; `game_hud.gd` `overlay_rect` | Confirmed in source; engine warning-free **unverified** |
| `Image.create_empty` | Used for 64×64 wear maps | `station_builder.gd:597` | Requires Godot 4.2+; project tags 4.3 |
| `@tool` on builder + interactable | Needed for editor preview | first line of both scripts | Editor behaviour unverified |
| Compact input events | Abbreviated `Object(InputEventKey,"physical_keycode":N)` | `project.godot:30–36` | **Unverified risk** — Godot editor normally writes many more properties |
| `CharacterBody3D.look_at` | Forces facing the train | `game.gd:264` | Unverified gameplay side-effect |
| `gdparse` / `gdlint` | Tools not installed | environment | Not run |

`res://` references in `project.godot`, `scenes/*.tscn`, and `*.gd` all resolve to files (`test_project.ProjectSmokeTests.test_all_res_paths_resolve` passed). `game.gd` `world["…"]` keys are a subset of the builder return dict.

### 7.2 Assets and textures

| Asset | Status |
| --- | --- |
| `railroad-straight.glb` (34736 B), `railroad-damaged-straight.glb` (36332 B), `railroad-rail-straight.glb` (15072 B) | Present; glTF JSON declares `Textures/colormap.png`; `extensionsRequired` empty |
| `kenney/wall-low.glb` (2672 B) | Instanced as parapet |
| `kenney/border.glb`, `roof-flat-center.glb`, `wall-corner.glb`, `wall-doorway-square.glb`, `wall-window-square.glb` | Present, **unused at runtime** |
| Placeholders | Both colormap PNGs are 64×64 RGBA, 260 bytes, **not** Kenney vendor sheets (`docs/ASSETS.md`) |
| Material override | `_reskin()` / parapet `material_override` so placeholders are not sampled |
| `.import` / `.godot` | **Absent** — first Godot open must import all GLBs |

### 7.3 Collision / navigation limitations

- Walkability is a 0.25 m 2D grid with a 0.32 m radius (`tests/test_navigation.py`). It asserts waiting desk, board, monitor, transcript, memo, switch 3 reachable with gate closed; phone and PA unreachable until open; return path after open.
- It does **not** include every solid box (benches are special-cased; canopy pillars, ticket grille, electrical panels, interactable AABBs are incomplete).
- Player can walk onto the track bed (platform slab ends ~x=6, bed starts x=6). Railway GLB will not stop the player.
- No floor collision on decorative puddles/seams (solid=false). Ceiling has no collision (cannot jump).

### 7.4 Performance risks (unmeasured)

| Risk | Evidence |
| --- | --- |
| Main-thread audio fill | `ambient_audio.gd:26–45` loops up to 2205 frames/tick with `randf` + `sin` |
| Many unique MeshInstance3D boxes | ~75 `box()` call sites; few MultiMeshes except parapet |
| Runtime texture generation | 64×64 CPU loops × 3 in `grime_texture` at build |
| OmniLights | 4 shadowless lights — reasonable for Compatibility |
| Fog | Disabled when `OS.has_feature("mobile")` (`station_builder.gd:77`) |
| Railway cost (documented, not measured here) | README/PR #2: 984 tris, 5 draw calls |

### 7.5 Android compatibility

| Item | Status |
| --- | --- |
| Landscape | `orientation=0` | Source present |
| Compatibility renderer | Present | |
| ETC2/ASTC import flag | Present | Takes effect only after import |
| Touch HUD | Present | Untested |
| Immersive / edge-to-edge | Not configured | |
| Safe area / notches | Not implemented | |
| Android Back | `quit_on_go_back` unset → Godot default **quit** | Risk |
| Focus loss pause | Not implemented | |
| Package ID / version code | No preset on `main` | Blocker for export |
| Icon | None | |
| Permissions | N/A (no preset) | |

### 7.6 UI scaling and touch

- Stretch mode `canvas_items` at 1280×720; font sizes are absolute theme overrides (17–53 px).
- Touch look region anchors `(0.50, 0.14)–(1.0, 1.0)`; joystick `(0.025, 0.67)–(0.195, 0.97)`; INTERACT `(0.79, 0.76)–(0.98, 0.94)`.
- Pause/document `reset_touch()` clears stick/look fingers (`game.gd` + `game_hud.gd:219–221`).
- No simulated-mouse fallback to show touch controls on desktop (unlike `3cc74e89` F3 toggle).

### 7.7 Save / accessibility / localization / packaging

| Area | Status |
| --- | --- |
| Settings save | `user://settings.cfg` audio.volume + controls.look |
| Story save | Missing |
| Localization | Missing (English-only story_text) |
| Accessibility | Narrative is on-screen text (good); no TTS, contrast options, or remapping UI |
| Packaging | `export_presets.cfg` gitignored and absent; `*.apk` gitignored; no CI |

### 7.8 Story / product identity risks

`main` is the four-chapter **Rohan / Nirva Halt** script. The unmerged branch uses **Kabir / Raatpur Junction**. Future missions must treat `main` as canon unless product explicitly rebases. Mixing files would break both stories.

---

## 8. Test execution results

Commands were run **without changing test code**. Tools that were missing were **not installed** (Mission 01 rule 7).

### 8.1 Python unittest — EXECUTED

```
python3 -m unittest discover -s tests -v
```

**Result: 38 tests, 0 failures, 0.061 s, exit 0.**

| Module | Tests | Result |
| --- | --- | --- |
| `test_editor_preview` | 4 | ok |
| `test_gdscript_blocks` | 3 | ok |
| `test_navigation` | 2 | ok |
| `test_project` | 6 | ok |
| `test_railway` | 23 | ok |

These prove file structure, `res://` path existence, story-flag strings, 2D walkability arithmetic, and GLB vertex-buffer vs builder constants. They **do not** prove Godot import, physics, rendering, audio, or touch.

### 8.2 GDScript parse — NOT EXECUTED (tool missing)

```
gdparse $(find scripts tests -name '*.gd')
```

`gdparse: command not found` (exit 127). `python3 -c "import gdtoolkit"` → `ModuleNotFoundError`. **Environmental limitation**, not a project failure.

### 8.3 GDScript lint — NOT EXECUTED (tool missing)

```
gdlint $(find scripts tests -name '*.gd')
```

`gdlint: command not found` (exit 127). `gdlintrc` is present in the repo for when gdtoolkit 4.3.x is available.

### 8.4 Godot-dependent tests — NOT EXECUTED (engine missing)

```
godot --headless --path . --editor --quit
godot --headless --path . --script res://tests/runtime_smoke.gd
```

`godot` is not on `PATH`; no binary under `/usr/bin`, `/usr/local/bin`, or `~/.local/share/godot`. `.godot/` does not exist.

`tests/runtime_smoke.gd` would: instantiate preview and main scenes, check railway AABB vs `LAID_TRACK`, title settings, pause stick reset, four-chapter `activate()` route, wrong switch reset, gate raycast, ending after 6.2 s. **Never run on this machine or, per PR #1–#3, on the machines that merged `main`.**

---

## 9. Godot runtime verification status

| Check | Status |
| --- | --- |
| Godot 4 installed | **No** |
| Project imported (`.godot/`) | **No** |
| Editor headless open | **Not run** |
| F5 main scene | **Not run** |
| F6 station preview | **Not run** |
| `runtime_smoke.gd` | **Not run** |
| Visual / audio playtest | **Not run** |

Do not treat README’s “Ran 38 tests … gdparse OK … gdlint Success” as a result of **this** audit. Those strings describe a previous author’s machine. This audit reproduced **only** the 38 Python tests.

---

## 10. Android toolchain status

All items below are **environmental limitations** of the audit sandbox, except the missing preset which is a **project** gap on `main`.

| Tool | Status |
| --- | --- |
| JDK 17 | **Absent** (`java` / `javac` not found; `JAVA_HOME` empty; `/usr/lib/jvm` empty) |
| Android SDK | **Absent** (`ANDROID_HOME` / `ANDROID_SDK_ROOT` empty) |
| ADB | **Absent** |
| Godot Android export templates | **Absent** (`~/.local/share/godot/export_templates` missing) |
| `export_presets.cfg` on `main` | **Absent** (listed in `.gitignore`) |
| APK / AAB in repo | **None** (gitignored) |
| Debug keystore | **None** (correctly gitignored) |

The unmerged branch’s preset uses `package/unique_name="com.avenoxgames.thelastsignal"`, version `0.1.0`, arm64-v8a + armeabi-v7a, immersive mode. That file is **not** on `main`.

---

## 11. Known limitations

Honest limitations already documented in `README.md` and confirmed by source:

1. No engine/device playtest; not a verified 10–20 minute commercial release.
2. Progress is not saved.
3. No localization, accessibility narration, recorded voice, or hardware benchmark.
4. Environment is low-cost primitive blockout plus two CC0 Kenney kits.
5. Kenney colormap is a project-original placeholder; materials override it.
6. Fog is desktop-only.
7. `runtime_smoke.gd` does not prove physical reachability, touch ergonomics, frame rate, or story length.
8. Five Building Kit modules are unused.
9. Two product lines exist in Git (Nirva/Rohan vs Raatpur/Kabir).

Additional limitations found in this audit:

10. Compact input-map serialization untested.
11. Android Back likely quits the process.
12. Audio synthesis is main-thread and unheard.
13. No app icon or version metadata.
14. No pause when the app loses focus.
15. Train look-at still uses x=8.1 after the body was moved to x=8.0.

---

## 12. Prioritized production blockers

Confirmed = observed in files or command output. Unverified = plausible risk not proven at runtime.

### P0 — Critical (cannot ship or even honestly call the build “playable”)

| ID | Description | Evidence | Files | Impact | Resolution | Future mission |
| --- | --- | --- | --- | --- | --- | --- |
| P0-1 | Godot has never imported or run this project in this environment; historical PRs also did not | `godot` missing; no `.godot/`; PR #1–#3 bodies | whole project, `tests/runtime_smoke.gd` | Unknown runtime errors, failed GLB import, broken input map | Install Godot 4.3+ (do not do this in M01), import, run smoke + manual route | **M02** |
| P0-2 | No Android export preset on `main` | `.gitignore` line `export_presets.cfg`; file absent | `.gitignore`, missing preset | Cannot produce APK from `main` | Add a credential-free Android preset (package ID, arm64, landscape) | **M06** (draft in M05) |
| P0-3 | No JDK / SDK / templates / ADB here and none documented as present on `main` | commands in §10 | environment + repo | Cannot export or install | Provide toolchain on a build machine; keep secrets out of Git | **M06** |
| P0-4 | Compact `project.godot` input events may not deserialize | `project.godot:30–36` vs full Godot serialization | `project.godot` | WASD/E/J/Esc might be unbound | Open in editor, re-save input map, retest | **M02** |

P0-1 and P0-4 are **unverified defects** until Godot runs. P0-2 is a **confirmed project gap**. P0-3 is an **environment + project** gap.

### P1 — Essential gameplay and release requirements

| ID | Description | Evidence | Files | Impact | Resolution | Mission |
| --- | --- | --- | --- | --- | --- | --- |
| P1-1 | Android Back likely quits instead of pause | `quit_on_go_back` unset | `project.godot`, `game.gd` | Accidental exit mid-chapter | Set `quit_on_go_back=false`; map back to pause | M05 |
| P1-2 | Touch / landscape / HUD never tested on a phone | no device, no APK | `game_hud.gd`, look/joystick | Unusable controls possible | Device QA: two-finger look, joystick + interact, notches | M05 |
| P1-3 | Four-chapter route unproven in engine | smoke not run | `game.gd`, `runtime_smoke.gd` | Softlocks, gate ray misses, timer bugs | Run `runtime_smoke.gd` then a human playthrough including wrong puzzle order | M02 / M03 |
| P1-4 | GLB import + placeholder colormap | no `.import`; 260-byte PNGs | `*.glb`, `Textures/colormap.png` | Pink/missing meshes if import fails; ugly if override fails | First import + smoke `check_railway`; optional genuine CC0 colormap | M02 / M04 |
| P1-5 | No app icon, version, or package identity on `main` | `project.godot` has no icon/version | `project.godot` | Store/install identity missing | Add icon + `config/version`; unique package ID | M06 |
| P1-6 | No pause on focus loss | no `NOTIFICATION_APPLICATION_FOCUS_OUT` | `game.gd` | Player walks while overlayed | Pause on background | M05 |
| P1-7 | Divergent unmerged prototype | §3.4 | `origin/arena/3cc74e89-the-last-signal` | Accidental merge would destroy Nirva Halt story and Kenney railway | Keep `main` canon; harvest isolated ideas | process / M05–M06 |
| P1-8 | Collision/reachability only approximated | `test_navigation.py` disclaimer | builder + player | Player stuck or gate bypass | In-engine capsule traces along the route | M02 |

### P2 — Quality, performance, polish

| ID | Description | Evidence | Files | Impact | Resolution | Mission |
| --- | --- | --- | --- | --- | --- | --- |
| P2-1 | Main-thread audio fill | `ambient_audio.gd:26–45` | that file | Frame hitch / crackle on low-end phones | Move to thread or `AudioStreamGenerator` best practice; profile | M04 / M05 |
| P2-2 | Blockout-only station; 5 unused Kenney modules | `kenney/README.md` | `kenney/*.glb` | Reads as prototype | Art pass using unused modules carefully (do not break collisions) | M04 |
| P2-3 | Train look target x=8.1 vs body x=8.0 | `game.gd:264` vs builder train at 8.0 | `game.gd` | Minor camera aim error | Point look_at at 8.0 | M03 |
| P2-4 | No how-to-play / credits in-game | HUD title has only BEGIN/SETTINGS | `game_hud.gd` | First-run confusion; license credit optional under CC0 but good practice | Add screens; Kenney credit | M04 |
| P2-5 | Label3D signage + tiny interactables | `label()` pixel_size 0.008 | builder | Unreadable on phones | Scale/contrast pass | M04 |
| P2-6 | Fog off on mobile | `station_builder.gd:77` | builder | Atmosphere drop on target platform | Cheap fog alternative or accept | M04 / M05 |
| P2-7 | Draw-call count from many BoxMeshes | ~75 box instances | builder | Possible GPU cost | Merge by material (idea exists on 3cc74e89) | M05 |
| P2-8 | Settings incomplete | only volume + sensitivity | `game.gd` / HUD | No invert-Y, no control diagram | Expand settings | M05 |

### P3 — Optional future improvements

| ID | Description | Mission |
| --- | --- | --- |
| P3-1 | Story progress save / chapter select | later |
| P3-2 | Localization | later |
| P3-3 | Recorded rain / PA / Rohan VO (keep text) | M04+ |
| P3-4 | Gamepad (present on unmerged branch) | M05 |
| P3-5 | Flashlight | optional |
| P3-6 | Genuine Kenney colormap + drop material_override | M04 |
| P3-7 | Accessibility: TTS, colorblind, larger UI scale | later |
| P3-8 | Longer than the compact blockout / extra rooms | later |

---

## 13. Recommended development sequence

Dependency-aware roadmap. **Do not start implementation in M01.**

| Mission | Name | Depends on | Goal |
| --- | --- | --- | --- |
| **M01** | Repository Recovery & Baseline Audit | — | This report. **Done.** |
| **M02** | Core Gameplay & Interaction Validation | Godot 4.3+ available on the worker | Import project; run `runtime_smoke.gd`; fix any **engine** load/script errors; verify walk, look, ray, gate collision, pause stick reset. Do **not** rewrite systems. If compact input map fails, re-save it. |
| **M03** | Story, Puzzle & Progression Completion | M02 green in-engine | Human + scripted full route: wrong puzzle order, journal, monitor second visit, phone, cut-off, ending, restart. Fix only confirmed progression bugs (e.g. look_at target). |
| **M04** | Environment, Audio & Visual Polish | M02 (stable builder) | Lighting/readability, optional Kenney colormap, unused modules only if collision-safe, audio quality, credits. |
| **M05** | Android Controls, Optimization & Device QA | M02 + a device or emulator | Touch ergonomics, Back button, focus-loss pause, safe area, performance (audio thread, draw calls), landscape. |
| **M06** | Android Export, Release QA & Packaging | M05 + JDK 17 + SDK + templates | Credential-free preset, icon, version, debug APK, logcat launch, store checklist. No secrets in Git. |

**Reorder notes:**

- M02 is the real gate. Without Godot, M03–M06 would be speculation.
- Do **not** merge `3cc74e89` as M02. If Android export is needed early, **copy the preset pattern** onto `main` rather than replacing the game.
- If Godot 4.3 vs 4.4.1 vs 4.7 becomes an issue, pin one version in M02 and record it; `main` currently advertises **4.3 features** and README **4.4.1 recommended**.

---

## 14. Mission 01 completion checklist

| Item | Status |
| --- | --- |
| Inspected latest remote `main` | Yes — `3172ebf566d9b83a311dd7697a776ecd98e82c04` |
| Baseline SHA recorded | Yes |
| Worked on assigned Arena branch, not `main` | Yes — `arena/5162e7d4-the-last-signal` |
| Application code/assets untouched | Yes — only this report added |
| No installs, no merges, no cherry-picks | Yes |
| Git / PR / divergent-branch inventory | Yes |
| Architecture + gameplay audit | Yes |
| Python tests executed | Yes — 38 OK |
| gdparse/gdlint attempted | Yes — tools missing |
| Godot attempted | Yes — not installed |
| Android toolchain probed | Yes — absent |
| Production blockers prioritized | Yes |
| Future missions proposed, not implemented | Yes |
| Report path `docs/MISSION_01_REPOSITORY_BASELINE_AUDIT.md` | Yes |

---

## 15. Evidence and exact commands used

### 15.1 Git / GitHub

```
git fetch origin
git fetch origin 'refs/heads/*:refs/remotes/origin/*'
git rev-parse HEAD
git rev-parse origin/main
git log --oneline --decorate --all
git log --format="%H %ad %an %s" --date=iso --all
git branch -a
git rev-list --count origin/main..origin/arena/3cc74e89-the-last-signal   # 3
git rev-list --count origin/arena/3cc74e89-the-last-signal..origin/main   # 10
git merge-base origin/main origin/arena/3cc74e89-the-last-signal         # 10c58c3…
git diff --stat origin/main...origin/arena/3cc74e89-the-last-signal
gh repo view --json defaultBranchRef,name,url,isPrivate,pushedAt
gh pr list --state all --json number,title,state,headRefName,mergedAt
gh pr view 1; gh pr view 2; gh pr view 3
gh issue list --state all
gh release list
```

### 15.2 Tests and toolchain

```
python3 -m unittest discover -s tests -v
# Ran 38 tests in 0.061s  OK

gdparse $(find scripts tests -name '*.gd')     # command not found, 127
gdlint $(find scripts tests -name '*.gd')      # command not found, 127
command -v godot                               # not found
java -version                                  # not found
command -v adb                                 # not found
python3 --version                              # Python 3.11.2
```

### 15.3 Source facts (line references)

- Main scene: `scenes/main.tscn` → `scripts/game.gd`
- Puzzle order: `scripts/game.gd:9` `ORDER := ["3", "1", "2"]`
- Settings path: `scripts/game.gd:10` `user://settings.cfg`
- Train look_at: `scripts/game.gd:264`
- Player capsule / ray: `scripts/player.gd:20–36`
- Touch HUD gate: `scripts/ui/game_hud.gd:100`
- Fog mobile off: `scripts/station_builder.gd:77`
- Railway constants: `scripts/station_builder.gd:10–27`
- Audio fill loop: `scripts/ambient_audio.gd:26–45`
- Orientation landscape: `project.godot:15`
- Features 4.3 / GL Compatibility / Mobile: `project.godot:7`

### 15.4 What this audit did not do

- Did not run Godot.
- Did not install gdtoolkit, Godot, JDK, or Android SDK.
- Did not merge or cherry-pick `3cc74e89`.
- Did not modify `scripts/`, `scenes/`, `project.godot`, or assets.
- Did not export an APK.
- Did not claim 10–20 minute playtime.

---

*End of Mission 01 report. Canonical baseline remains `3172ebf566d9b83a311dd7697a776ecd98e82c04` on `main`.*
