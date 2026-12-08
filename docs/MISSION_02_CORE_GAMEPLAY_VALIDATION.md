# Mission 02 — Core Gameplay & Interaction Validation

| Field | Value |
| --- | --- |
| Project | THE LAST SIGNAL |
| Studio | AVENOX |
| Mission | M02 Core Gameplay & Interaction Validation |
| Date | 2026-12-08 (UTC) |
| Canonical story | Nirva Halt / Aarav Sen / Rohan (main) |
| Working branch | `arena/5162e7d4-the-last-signal` |
| Mission 01 report commit | `9bcc9e2a69a808941b3600c9e12d4c8fd860a7f9` |
| Canonical main baseline | `3172ebf566d9b83a311dd7697a776ecd98e82c04` |
| **Mission status** | **BLOCKED** |

Godot 4 was not installed and the official 4.4.1 Linux binary could not be obtained from this environment. Engine-dependent work was stopped. No gameplay, scene, or project-settings files were modified. This document is not an in-engine pass.

---

## 1. Executive summary

Mission 02 requires validating THE LAST SIGNAL **inside Godot**: first import, `runtime_smoke.gd`, player movement, interaction, and the four-chapter route through the Platform Three gate.

Those checks **did not run**. `godot` is not on `PATH`. The official Godot 4.4.1 `linux.x86_64` zip and `SHA512-SUMS.txt` live on GitHub Releases, which **HTTP 302** to `release-assets.githubusercontent.com` / `objects.githubusercontent.com`. Those hosts are not reachable from this sandbox (`curl`: `SSL_ERROR_SYSCALL`; `gh release download`: `EOF`). Checksums therefore could not be verified either.

Per Mission 02: *If Godot cannot be made available, STOP engine-dependent work.* No speculative GDScript or `project.godot` edits were made. Offline Python tests still pass (38/38). `gdparse` / `gdlint` remain unavailable.

**Do not treat the game as engine-validated.** Re-run M02 on a machine that can install official Godot 4.4.1 (or 4.3+) before M03.

---

## 2. Baseline and branch information

| Item | Value |
| --- | --- |
| Remote | `https://github.com/studioavenox-ux/the-last-signal.git` |
| `origin/main` | `3172ebf566d9b83a311dd7697a776ecd98e82c04` (unchanged) |
| Assigned Arena branch | `arena/5162e7d4-the-last-signal` @ `9bcc9e2a69a808941b3600c9e12d4c8fd860a7f9` before this report |
| Working tree at start | clean |
| Requested extra branch | `arena/mission-02-core-validation` — **not created**. Arena sessions are bound to the assigned branch; creating or pushing another branch would drop this work from the session. Mission 01 report remains on this branch. |
| Divergent prototype | `origin/arena/3cc74e89-the-last-signal` **not merged, not reused** |

Commands:

```
git fetch origin
git rev-parse --abbrev-ref HEAD    # arena/5162e7d4-the-last-signal
git rev-parse HEAD                 # 9bcc9e2a69a808941b3600c9e12d4c8fd860a7f9
git status                         # clean
```

---

## 3. Exact Godot version

**Unavailable.** No binary, no version string.

```
command -v godot     # not found
find /home /opt /usr # no engine binary (only project.godot)
uname -m             # x86_64
```

README recommends Godot 4.4.1. `project.godot` feature tag is `4.3`. Neither was executed.

### 3.1 Attempt to obtain official Godot 4.4.1

| Step | Result |
| --- | --- |
| `gh api repos/godotengine/godot/releases/tags/4.4.1-stable` | Success. Asset `Godot_v4.4.1-stable_linux.x86_64.zip` (62203199 bytes), `SHA512-SUMS.txt` (4577 bytes) |
| `curl` zip to `/home/user/.local/godot-4.4.1` | Fail: `curl: (35) OpenSSL SSL_connect: SSL_ERROR_SYSCALL in connection to release-assets.githubusercontent.com:443` |
| `gh release download 4.4.1-stable --repo godotengine/godot --pattern 'Godot_v4.4.1-stable_linux.x86_64.zip'` | Fail: GET `https://release-assets.githubusercontent.com/...` EOF |
| `gh api -H "Accept: application/octet-stream" repos/godotengine/godot/releases/assets/240898538` (SHA512) | Fail: same CDN EOF; 0 bytes written |
| `curl -sI` GitHub download URL | HTTP/2 **302** `location: https://objects.githubusercontent.com/github-production-release-asset-2e65be/...` |
| Checksum verification | **Not performed** — archive never landed |
| `scons` | not installed (gcc/g++ present). Compiling from source was **not** attempted: Mission 02 asks for the official binary + checksum, and building would need extra system packages (`sudo` forbidden). |

Isolated install directory `/home/user/.local/godot-4.4.1` was not populated.

---

## 4. Import results

**Not run.**

```
godot --headless --path . --editor --quit
```

`godot: not found`. No `.godot/` directory. GLB import, input-map load, and script compile output do not exist.

---

## 5. Runtime smoke results

**Not run.**

```
godot --headless --path . --script res://tests/runtime_smoke.gd
```

`godot: not found`. `tests/runtime_smoke.gd` was **not changed**. It still covers preview build, main scene title/settings/pause stick reset, chapters 1–4 via `activate()`, wrong switch reset, gate raycast, ending timer. Those assertions have **never** executed in this environment (same as Mission 01 / PRs #1–#3).

---

## 6. Player controller validation

**Not executed in engine.** Source was not used as a substitute for a Godot test.

`scripts/player.gd` was not modified. Headless/windowed movement, mouse look, and touch look remain **UNVERIFIED**.

| Check | Status |
| --- | --- |
| Forward / back / strafe | NOT RUN |
| Gravity / floor | NOT RUN |
| Wall collision | NOT RUN |
| Frozen while reading / paused | NOT RUN |
| Mouse look / recapture | NOT RUN |
| Touch look | NOT RUN |
| Camera stability / `look_at` during arrival | NOT RUN |

Interactive window and physical-device tests were not possible.

---

## 7. Movement and collision results

**Not executed in engine.**

Offline Python walkability (`test_navigation.py`) still passes; that is a 2D grid approximation, not Godot physics. Gate squeeze, track-bed walking, and capsule vs `StaticBody3D` remain **UNVERIFIED**.

---

## 8. Interaction results

**Not executed in engine.**

| Check | Status |
| --- | --- |
| Raycast 3.3 m / target detection | NOT RUN |
| Prompt text | NOT RUN |
| E-key | NOT RUN (input map also unverified) |
| Android INTERACT button | NOT RUN |
| Disabled phone / override | NOT RUN |

---

## 9. Story progression results

**Not executed in engine.** Required sequence (intro → logbook → board → monitor → transcript → memo → wrong switch reset → 3→1→2 → passenger list → gate) was **not** driven in Godot. No story files were edited. Canonical Nirva Halt / Rohan text is unchanged.

---

## 10. Confirmed defects

No **new in-engine defects** were confirmed, because the engine did not run.

**Confirmed this mission (environment / process):**

| ID | Description | Evidence |
| --- | --- | --- |
| E-1 | Godot binary absent | `command -v godot` fails |
| E-2 | Official 4.4.1 zip cannot be fetched | GitHub Releases 302 to blocked `*.githubusercontent.com` |
| E-3 | Checksum file cannot be fetched | same CDN failure |
| E-4 | `gdparse` / `gdlint` absent | `command not found`; `No module named 'gdtoolkit'` |
| E-5 | Project never imported | no `.godot/` |

Defects listed in Mission 01 (compact input map, Android Back, GLB import, `look_at` x=8.1, main-thread audio) stay **unverified risks**, not newly confirmed bugs.

---

## 11. Fixes implemented

**None.** Gameplay, scenes, tests, and `project.godot` are byte-identical to Mission 01 HEAD `9bcc9e2` aside from this report file.

Making player/`project.godot` edits without engine output would violate Mission 02 (*Do not make speculative changes* / *Do not pretend a source inspection is an engine test*).

---

## 12. Regression tests added

**None.** Extending `runtime_smoke.gd` without being able to run it would not be evidence.

---

## 13. Remaining unverified features

Everything Mission 02 asked to validate:

- First import / script compile / input map
- Station preview `@tool` camera
- Railway GLB instance placement in a live scene
- Title, settings, pause, touch reset
- Player move / look / ray / gate collision
- Puzzle 3→1→2 and wrong-order reset
- Monitor passenger list and gate open
- Ending timer
- Desktop mouse recapture
- Android touch (still needs a device even after Godot exists)

---

## 14. Remaining blockers

| Priority | Blocker | Unblocks |
| --- | --- | --- |
| P0 | Official Godot 4.4.1 (or tagged 4.3+) binary with verified checksum on the worker | M02 import + smoke |
| P0 | Outbound access to GitHub release CDN **or** a pre-placed engine binary outside git | obtaining Godot |
| P1 | `gdtoolkit` if parse/lint are required in CI | `gdparse` / `gdlint` |
| P1 | After Godot exists: compact input-map load, GLB import, smoke route | M03 |
| P1 | Android toolchain still absent (out of M02 scope) | M05/M06 |

**How to unblock M02**

1. Place verified `Godot_v4.4.1-stable_linux.x86_64` (or editor) on the PATH, **or** allow `objects.githubusercontent.com` / `release-assets.githubusercontent.com`.
2. Re-run this mission from the same git branch without skipping the engine commands.
3. Only then apply minimal fixes for failures those commands print.

---

## 15. Final mission status

**BLOCKED.**

| Gate | Result |
| --- | --- |
| Godot available | No |
| Import | Not run |
| Runtime smoke | Not run |
| Player / collision / interaction / story in engine | Not run |
| Python `unittest` | 38 OK (not an engine test) |
| gdparse / gdlint | Tools missing |
| Game code changed | No |
| Raatpur/Kabir prototype | Not used |

Offline checks that **did** execute:

```
python3 -m unittest discover -s tests -v
# Ran 38 tests in 0.063s  OK
```

```
gdparse $(find scripts tests -name '*.gd')   # command not found
gdlint $(find scripts tests -name '*.gd')    # command not found
godot --headless --path . --editor --quit    # not found
godot --headless --path . --script res://tests/runtime_smoke.gd  # not found
```

**Recommended next step:** Repeat **Mission 02** on a worker with official Godot. Do not start M03 (story/puzzle completion) or M05/M06 (Android) until import + `runtime_smoke.gd` have actually passed.

---

*End of Mission 02 report. No engine validation was performed.*
