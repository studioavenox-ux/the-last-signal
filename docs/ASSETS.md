# Asset and license register

| Component | Origin | License / attribution |
| --- | --- | --- |
| Station, platform, monitor figure, puddles, furniture, 3D signage, UI | Original procedural GDScript in this repository | Project-original; no external asset |
| Procedural fallback sleepers and rails (`ProceduralTrackFallback`) | Original procedural GDScript in `scripts/station_builder.gd` | Project-original; no external asset |
| 64 × 64 floor, wall and rust wear maps | Generated deterministically in `scripts/station_builder.gd` at runtime | Project-original; no external texture |
| Aarav/Rohan narrative, documents, journal, chapter/ending text | Original project writing | Project-original; no external asset |
| Rain-like noise, electrical hum, footsteps, signal cue, meme surprise sting | Original runtime synthesis in `scripts/ambient_audio.gd` | Project-original; no external asset |
| `memes/cat_rose*`, `memes/sideeye_dog*`, `memes/sad_cat*` (GIF + PNG frames) | Original generated stills, quantized to looping 256×256 GIF and three PNG frames for Godot | Project-original stand-ins. Not copies of third-party meme photographs. Godot 4.3 plays the PNG frames; the GIFs are the shipped source loops. |
| `railroad-straight.glb`, `railroad-damaged-straight.glb`, `railroad-rail-straight.glb` | Railway modules at the repository root; containers report generator `UnityGLTF`, glTF 2.0 | Kenney **Train Kit (1.1)**, https://kenney.nl — Creative Commons Zero (CC0), per the root `License.txt`. Additional credit in that file: Guus Vermeulen, Tony Schaer. Credit is optional under CC0. |
| `kenney/*.glb` building kit (6 modules) | Building-kit modules under `kenney/`; containers report generator `UnityGLTF`, glTF 2.0 | Kenney **Building Kit (1.0)**, https://kenney.nl — Creative Commons Zero (CC0), per `kenney/License.txt` |
| `Textures/colormap.png` | Kenney Train Kit colormap (512 × 512) copied from the CC0 shorepine/kenney collection | Kenney, CC0 |
| `kenney/Textures/colormap.png` | Kenney Building Kit colormap (512 × 512) | Kenney, CC0 |
| `kenney/train/*.glb` | Diesel loco, EMU car, coupler from Kenney Train Kit | Kenney Train Kit, CC0 |
| `kenney/factory/*.glb` | Curated Factory Kit props (machine, pipes, warning, crate, cone, panel) | Kenney Factory Kit, CC0 |
| `kenney/furniture/*.glb` | Curated Furniture Kit props (fan, wall lamp, bin, crate, books) | Kenney Furniture Kit, CC0 |
| `kenney/column.glb`, `gutter-vertical.glb`, `detail-pipe.glb` | Building Kit extras | Kenney Building Kit, CC0 |
| Godot game engine | https://godotengine.org/license/ | MIT license; retain Godot's license notice with distributed engine binaries |

## Measured module geometry

Read out of the `.glb` vertex buffers, not taken from filenames or documentation:

| Module | X (width) | Y (height) | Z (length) | Tris | Notes |
| --- | --- | --- | --- | --- | --- |
| `railroad-straight.glb` | −0.500 … 0.500 | 0 … 0.100 | 0 … 4.000 | 376 | Ballast, 6 sleepers, both rails |
| `railroad-damaged-straight.glb` | −0.514 … 0.514 | 0 … 0.100 | 0 … 4.000 | 376 | Displaced ballast, +0.014 spill each side |
| `railroad-rail-straight.glb` | −0.350 … 0.350 | 0 … 0.100 | 0 … 4.000 | 160 | Rails only, no ballast, no sleepers |
| `kenney/wall-low.glb` | −0.050 … 0.050 | 0 … 1.200 | −1.000 … 1.000 | 10 | Used for the trackside parapet |

All three railway modules put their rail heads at x = ±0.25 … ±0.30 … ±0.35, y = 0 … 0.100,
and all three carry rails right out to both end faces, so modules butt together with a
continuous gauge and no visible rail seam. Their ballast stops 0.207 short of each end, which
is why `station_builder.gd` lays one continuous formation strip underneath the whole run.
Winding is counter-clockwise and outward on all three, so back-face culling is safe.

**The two kits are not at the same scale.** The Building Kit is authored at 1 unit = 1 m
(2 m modules, 1.200 m and 2.400 m walls). The Train Kit railway is a toy scale — a 0.600 m
gauge inside a 1.000 m module. They are reconciled by scaling only the railway, uniformly by
2.8, which brings the gauge to 1.680 m (Indian broad gauge, 1676 mm) and matches the 2.65 m
wide train. Uniform scaling is deliberate: it preserves the kit's own sleeper and ballast
proportions instead of stretching them. The Building Kit parapet is laid unscaled.

Also note the railway containers carry a root node `translation: [0, −1, 0]` from the Unity
exporter, while the Building Kit nodes carry none. `station_builder.gd` measures the imported
bounding box at runtime and rebases it, so that offset is cancelled whichever way the importer
applies it.

## Note on the supplied GLB modules and their texture dependency

All nine `.glb` files in this repository (three railway modules at the root, six building-kit
modules under `kenney/`) declare exactly one texture, by relative URI:

```
"images": [{ "uri": "Textures/colormap.png", "name": "colormap" }]
```

Geometry buffers are embedded in each container's `BIN` chunk, `extensionsRequired` is empty,
and the colormap is the only external URI. Mission 03 replaced the 64 × 64 placeholders with
the genuine CC0 Kenney sheets (512 × 512) taken from `shorepine/kenney` on GitHub (Train Kit
sheet at `Textures/colormap.png`, Building Kit sheet at `kenney/Textures/colormap.png`).
`scripts/station_builder.gd` still applies `material_override` on imported surfaces so the
Nirva Halt palette, not Kenney's toy colours, is what renders.

## Note on what is and is not verified

External content bundled in this repository is limited to Kenney CC0 `.glb` modules and their
colormap PNGs, as listed above. No recordings, music or paid dependencies are bundled, and all
narrative text and audio synthesis remain project-original.
The provided visual references are **mood references only** and are not distributed as game
assets. Future additions must document name, author, original source URL, license and
attribution. This inventory is not a claim of legal registration or a formal
intellectual-property assignment.
