# Mission 04 — Meme flyers

Environmental Easter eggs only. Nirva Halt / Aarav / Rohan, the four-chapter objective chain, puzzle order `3 → 1 → 2`, and the ending are unchanged. Interactable transforms were not moved.

## What shipped

| Poster | Node | Placement |
| --- | --- | --- |
| Cat with rose | `MemePoster_cat_rose` | Waiting Room, `(-9.58, 0, 8.85)`, yaw `-PI/2` |
| Side-eye dog | `MemePoster_sideeye_dog` | Maintenance Corridor, `(5.18, 0, 8.35)`, yaw `-PI/2` |
| Sad cat | `MemePoster_sad_cat` | Platform Three, `(-9.58, 0, -5.45)`, yaw `-PI/2` |

Flyers are `QuadMesh` posters with no collision, so the 3.3 m investigation ray still hits logbook, memo, gate, phone, and cut-off. Animation uses three PNG frames (`memes/<id>_0/_1/_2.png`) because Godot 4.3 does not import GIF as `AnimatedTexture`. The looping GIFs remain in `memes/` as the source loops.

## Surprise rules

`scripts/meme_easter.gd` runs only while `game.state == "playing"`. A poster fires once per playthrough when **both** are true:

- camera is within 3.35 m of the flyer
- camera forward dot toward the flyer is at least 0.72

On fire (unless comfort mode is on): a ~0.3 s procedural sting (`AmbientAudio.surprise_sting`) and 1.7 s of faster frames plus amber emission on the quad. No fifth `OmniLight3D` — the station still has four shadowless lights, which `tests/runtime_smoke.gd` continues to require.

Scene reload (Restart) is what resets the one-shot flags.

## Settings

Settings now has **REDUCE SUDDEN AUDIO + VISUAL**, stored in `user://settings.cfg` under `comfort/reduce_effects`. When on, look+proximity still consumes the one-shot so the gag cannot later ambush the player, but the sting and emission flash are skipped.

## Verification

Python: `python3 -m unittest discover -s tests -v` (includes `tests/test_memes.py`).

Godot: this sandbox has no `godot` binary and GitHub release assets remain unreachable, so `tests/runtime_smoke.gd` was extended (poster ids, look+proximity one-shot, comfort mute, four-light budget, four-chapter route) but **was not executed**. Source inspection is not an engine test.
