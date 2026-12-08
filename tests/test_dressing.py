"""Offline checks for Mission 03 dressing assets and named collision shapes."""
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]
BUILDER = (ROOT / "scripts/station_builder.gd").read_text()
GAME = (ROOT / "scripts/game.gd").read_text()

REQUIRED_GLB = [
    "kenney/train/train-diesel-a.glb",
    "kenney/train/train-electric-city-a.glb",
    "kenney/train/train-connector.glb",
    "kenney/factory/machine.glb",
    "kenney/factory/warning-orange.glb",
    "kenney/factory/pipe-large.glb",
    "kenney/furniture/ceilingFan.glb",
    "kenney/furniture/trashcan.glb",
    "kenney/column.glb",
    "kenney/gutter-vertical.glb",
    "kenney/wall-window-square.glb",
    "kenney/roof-flat-center.glb",
]


class DressingTests(unittest.TestCase):
    def test_selected_dressing_models_are_present(self):
        for rel in REQUIRED_GLB:
            with self.subTest(rel=rel):
                self.assertTrue((ROOT / rel).is_file(), rel)

    def test_builder_instances_dressing_without_moving_interactables(self):
        self.assertIn("func dress_environment(train: Node3D)", BUILDER)
        self.assertIn("dress_environment(train)", BUILDER)
        for caption in [
            '"Station logbook"',
            '"Departure board"',
            '"Security monitor"',
            '"Operator transcript"',
            '"Maintenance memo"',
            '"Platform Three gate"',
            '"Ringing service phone"',
            '"Emergency announcement cut-off"',
        ]:
            self.assertIn(caption, BUILDER)
        self.assertIn('Vector3(-8, 1.14, 8.2)', BUILDER)
        self.assertIn('Vector3(0, 1.18, 0)', BUILDER)
        self.assertIn('Vector3(-1.8, 0.9, -10.3)', BUILDER)

    def test_unlock_door_does_not_assume_a_live_named_shape_only(self):
        self.assertIn("find_children", GAME)
        self.assertIn('shape.name = "CollisionShape3D"', BUILDER)

    def test_kit_props_are_visual_only(self):
        body = BUILDER.split("func kit_prop(", 1)[1].split("\nfunc ", 1)[0]
        self.assertNotIn("StaticBody3D", body)
        self.assertNotIn("collision", body.lower())

    def test_railway_smoke_compares_world_space_bounds(self):
        smoke = (ROOT / "tests/runtime_smoke.gd").read_text()
        self.assertNotIn("affine_inverse", smoke)
        self.assertIn("mesh.global_transform * mesh.get_aabb()", smoke)
        self.assertIn("func require_unlocked", smoke)
        self.assertIn('LAID_TRACK := [', smoke)


if __name__ == "__main__":
    unittest.main()
