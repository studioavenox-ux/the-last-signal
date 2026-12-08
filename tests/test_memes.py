"""Offline checks for Mission 04 meme flyers. Not an engine playtest."""
from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1]
BUILDER = (ROOT / "scripts/station_builder.gd").read_text()
GAME = (ROOT / "scripts/game.gd").read_text()
HUD = (ROOT / "scripts/ui/game_hud.gd").read_text()
AUDIO = (ROOT / "scripts/ambient_audio.gd").read_text()
POSTER = (ROOT / "scripts/meme_poster.gd").read_text()
EASTER = (ROOT / "scripts/meme_easter.gd").read_text()
STORY = (ROOT / "scripts/story_text.gd").read_text()
SMOKE = (ROOT / "tests/runtime_smoke.gd").read_text()

POSTERS = [
    ("cat_rose", "Vector3(-9.58, 0.0, 8.85)"),
    ("sideeye_dog", "Vector3(5.18, 0.0, 8.35)"),
    ("sad_cat", "Vector3(-9.58, 0.0, -5.45)"),
]


class MemeEasterTests(unittest.TestCase):
    def test_frame_and_gif_files_exist(self):
        for name, _pos in POSTERS:
            gif = ROOT / "memes" / f"{name}.gif"
            self.assertTrue(gif.is_file(), name)
            self.assertLess(gif.stat().st_size, 400_000, f"{name}.gif is too large to ship")
            for index in range(3):
                frame = ROOT / "memes" / f"{name}_{index}.png"
                self.assertTrue(frame.is_file(), frame.name)
                self.assertGreater(frame.stat().st_size, 1000, frame.name)

    def test_posters_hang_in_the_three_rooms_without_collision(self):
        self.assertIn("func hang_posters()", BUILDER)
        self.assertIn("hang_posters()", BUILDER.split("func hang_posters()", 1)[0])
        for name, pos in POSTERS:
            self.assertIn(f'"{name}"', BUILDER)
            self.assertIn(pos, BUILDER)
        body = BUILDER.split("func hang_posters()", 1)[1].split("\nfunc ", 1)[0]
        self.assertNotIn("StaticBody3D", body)
        self.assertNotIn("CollisionShape3D", body)
        self.assertNotIn("OmniLight3D", body)
        self.assertNotIn("light(", body)

    def test_interactables_did_not_move(self):
        for snippet in [
            'Vector3(-8, 1.14, 8.2)',
            'Vector3(-8, 1.9, 10.45)',
            'Vector3(-8, 1.46, 0.85)',
            'Vector3(2.5, 1.05, 7.7)',
            'Vector3(7.4, 1.15, 9.1)',
            'Vector3(0, 1.18, 0)',
            'Vector3(-1.8, 0.9, -10.3)',
            'Vector3(-4.0, 1.19, -9.1)',
        ]:
            self.assertIn(snippet, BUILDER)

    def test_look_and_proximity_are_both_required(self):
        self.assertIn("const PROXIMITY", EASTER)
        self.assertIn("const LOOK_DOT", EASTER)
        self.assertIn("forward.dot(toward / distance)", EASTER)
        self.assertIn("play_surprise(reduce_effects)", EASTER)
        self.assertIn("if fired or not is_inside_tree()", POSTER)
        self.assertIn("fired = true", POSTER)

    def test_settings_can_reduce_sudden_effects(self):
        self.assertIn("REDUCE SUDDEN AUDIO + VISUAL", HUD)
        self.assertIn("signal reduce_effects_changed(value: bool)", HUD)
        self.assertIn('config.set_value("comfort", "reduce_effects", reduce_effects)', GAME)
        self.assertIn("func surprise_sting()", AUDIO)
        self.assertIn("sting_remaining", AUDIO)
        self.assertIn("if calm:", POSTER)
        self.assertIn("emission_energy_multiplier = 2.2", POSTER)

    def test_story_and_light_budget_are_unchanged(self):
        for passage in ["INTRO", "LOGBOOK", "FEED", "TRANSCRIPT", "MEMO",
                        "PASSENGERS", "CALL", "ENDING"]:
            self.assertRegex(STORY, rf"(?m)^const {passage} :=")
        self.assertIn("AARAV SEN", STORY)
        self.assertIn("ROHAN SEN", STORY)
        self.assertIn("const ORDER := [\"3\", \"1\", \"2\"]", GAME)
        self.assertEqual(BUILDER.count("light(Vector3"), 4)
        self.assertIn("OmniLight3D\", true, false).size() == 4", SMOKE)
        self.assertIn("waiting-room poster did not fire", SMOKE)
        self.assertIn("reduced effects still played a sting", SMOKE)


if __name__ == "__main__":
    unittest.main()
