# Nirva Halt — art direction

**Setting:** Fictional Nirva Halt. 11:47 PM. Heavy monsoon. Closed twelve years.  
**Style:** Stylized realism. Recognisable station proportions, worn materials, no cartoon kitsch and no neon.

## Identity

The player should read one place: a small Indian halt that lost its last train in 2014. Teal plaster, amber lamps, oxidised steel, wet floors. Isolation first, spectacle never.

## Palette

| Role | Direction | Implementation notes |
| --- | --- | --- |
| Shell | Dark charcoal / faded teal | `wall`, `plaster` |
| Floor | Weathered wet grey | `floor` + puddles `water` |
| Metal | Oxidised steel | `metal`, `rail_steel` |
| Rust | Brown-orange | `rust` |
| Lamps | Warm amber | `amber` emission, 4 OmniLights |
| Night | Deep navy | moonlight + fog + `navy` rain |
| Shadows | Near black | no realtime shadows; pools from omni range |

Avoid saturated cyan/magenta emission except the small teal emergency lamps after power restore (gameplay).

## Architecture

- Four rooms kept: concourse, waiting (west), maintenance (east), Platform 03 (north).
- Building Kit at 1 m scale for posts, gutters, doorway/window frames, canopy bays.
- Train Kit railway remains gauge 1.680 m, scale 2.8, 33.6 m run.
- Furniture Kit only where native size is plausible (bin, fan, lamp), always reskinned.

## Props

Every prop must be station, weather, or electrical. No lounge sofas. Puzzle switches stay the three rust boxes; extra factory levers sit on the back-wall cabinet so they cannot steal the ray.

## Train

Train 03 is a short diesel + city car on the existing `DistantTrain` node. Tween, visibility, and story timing are unchanged. Procedural boxes remain as fallback if a GLB fails to import.

## Lighting

- Directional moonlight, energy 0.18, no shadows.
- Four shadowless OmniLights (hall, waiting, maintenance, platform) still drive the power-restore event.
- Extra amber meshes are emission only.
- Fog always on; slightly thinner on mobile.
- CPU rain, 70 particles, Compatibility-safe.

## Android constraints

- No extra shadow-casting lights.
- No volumetric fog.
- Shared materials, visual-only kit instances, no collision on dressing.
- Wear maps stay 64 px. Kenney colormaps are 512 px but not sampled at runtime.

## What this is not

A Kenney showreel, a cartoon halt, or a sci-fi concourse. If a download does not look like Nirva Halt after reskin, it stays out of the scene.
