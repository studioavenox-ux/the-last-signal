# Station flyers

Three looping posters for Nirva Halt:

| File stem | Room | Wall |
| --- | --- | --- |
| `cat_rose` | Waiting Room | west wall, north of the log desk |
| `sideeye_dog` | Maintenance Corridor | inner west wall, near the memo |
| `sad_cat` | Platform Three | left boundary, between the glass notices |

Each stem ships a 256×256 looping GIF plus `_0`, `_1`, `_2` PNG frames. Godot 4.3 does not treat GIF as an `AnimatedTexture`, so `scripts/meme_poster.gd` swaps the PNG frames at runtime.

These images are original generated artwork for this project. They are not copies of copyrighted internet memes.
