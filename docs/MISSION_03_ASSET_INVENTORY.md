# Mission 03 — Asset inventory

Curated Kenney CC0 models only. Source: existing repo files plus `https://github.com/shorepine/kenney` (Kenney art, CC0). kenney.nl was not used (host not reachable from this worker).

## Already in the repository (before M03)

| File | Kit | License | Approx. size | Used |
| --- | --- | --- | --- | --- |
| `railroad-straight.glb` | Train 1.1 | CC0 | 1.0 × 0.1 × 4.0 m, 376 tris | Yes — Platform 03 |
| `railroad-damaged-straight.glb` | Train 1.1 | CC0 | 1.028 × 0.1 × 4.0 m, 376 tris | Yes |
| `railroad-rail-straight.glb` | Train 1.1 | CC0 | 0.70 × 0.1 × 4.0 m, 160 tris | Yes |
| `kenney/wall-low.glb` | Building 1.0 | CC0 | 0.1 × 1.2 × 2.0 m | Yes — parapet |
| `kenney/roof-flat-center.glb` | Building 1.0 | CC0 | 2 × 0.1 × 2 m | Yes as of M03 — canopy |
| `kenney/wall-doorway-square.glb` | Building 1.0 | CC0 | 0.2 × 2.4 × 2 m | Yes as of M03 — entrance frame |
| `kenney/wall-window-square.glb` | Building 1.0 | CC0 | 0.2 × 2.4 × 2 m | Yes as of M03 — waiting window |
| `kenney/wall-corner.glb` | Building 1.0 | CC0 | 2 × 2.4 × 2 m | No — scale fights the existing shell |
| `kenney/border.glb` | Building 1.0 | CC0 | 0.2 × 0.3 × 2 m | No |

## Selected in M03 (copied, not the whole kits)

| File | Kit | Vertex AABB (m) | Why |
| --- | --- | --- | --- |
| `kenney/train/train-diesel-a.glb` | Train | 1.2 × 1.44 × 2.4 | Passenger-era diesel silhouette for Train 03 |
| `kenney/train/train-electric-city-a.glb` | Train | 1.1 × 1.52 × 2.4 | Second car / coach mass |
| `kenney/train/train-connector.glb` | Train | 0.9 × 0.9 × 0.2 | Coupler between cars |
| `kenney/column.glb` | Building | 0.5 × 2.4 × 0.5 | Canopy posts |
| `kenney/gutter-vertical.glb` | Building | 0.31 × 2.0 × 0.31 | Exterior downpipes |
| `kenney/detail-pipe.glb` | Building | 0.43 × 0.43 × 0.43 | Wall fitting |
| `kenney/factory/machine.glb` | Factory | 1.2 × 1.3 × 1.5 | Electrical-room cabinet (visual) |
| `kenney/factory/lever-single.glb` | Factory | 0.5 × 0.2 × 0.34 | Isolator on the cabinet, not a puzzle switch |
| `kenney/factory/pipe-large.glb` | Factory | 1 × 1 × 1 | Overhead conduit |
| `kenney/factory/pipe-large-valve.glb` | Factory | 1 × 1 × 1.02 | Valve on conduit |
| `kenney/factory/warning-orange.glb` | Factory | 0.4 × 1.29 × 0.4 | HT marker |
| `kenney/factory/box-small.glb` | Factory | 0.60 × 0.55 × 0.5 | Spare crate |
| `kenney/factory/structure-short.glb` | Factory | 0.3 × 0.5 × 1.1 | Cable tray |
| `kenney/factory/cone.glb` | Factory | 0.3 × 0.31 × 0.3 | Platform cone |
| `kenney/factory/screen-panel-small.glb` | Factory | 0.6 × 0.99 × 0.66 | Dead panel (not the story monitor) |
| `kenney/furniture/ceilingFan.glb` | Furniture | 0.46 × 0.13 × 0.53 | Waiting / hall fans, reskinned metal |
| `kenney/furniture/lampWall.glb` | Furniture | 0.39 × 0.16 × 0.26 | Waiting lamp, reskinned amber |
| `kenney/furniture/trashcan.glb` | Furniture | 0.50 × 0.91 × 0.44 | Platform bin |
| `kenney/furniture/cardboardBoxClosed.glb` | Furniture | 0.21 × 0.28 × 0.21 | Debris |
| `kenney/furniture/books.glb` | Furniture | 0.15 × 0.10 × 0.10 | Log-desk dressing |

All Kenney meshes are **reskinned** with project materials (`kit_prop` → `_reskin`). They add **no collision**.

Genuine CC0 colormaps (512 × 512) now sit at `Textures/colormap.png` (train kit) and `kenney/Textures/colormap.png` (building kit) so GLB URIs resolve. Surfaces still use `material_override`, so the sheet is imported but not sampled.

## Rejected

| Candidate | Reason |
| --- | --- |
| Entire Train / Furniture / Factory / Building kits | Too many draw calls and mixed toy colours; Friday forbade a kit dump |
| Kenney `bench.glb` / `desk.glb` at native scale | 0.4 m / 0.38 m — wrong for a railway hall; 6× stretch looks like a different game |
| Kenney nature / graveyard / castle / city kits | Wrong architecture language |
| Mint AI catalogue | Explicitly out of direction |
| `train-electric-bullet-*`, trams, freight tanks | Not an Indian night passenger train |
| Factory robots, conveyors, hoppers | Factory floor, not a halt electrical room |
| Furniture sofas, kitchen, bathroom | Domestic, not station |

## Procedural (project-original)

Station shell, collisions, interactables, puddles, moss, plaster, rain CPU particles, moonlight, wear textures, fallback sleepers/rails, and the box train silhouette (hidden if Kenney cars load).
