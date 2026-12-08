extends Node3D
## Animated station flyer. No collision, so investigation raycasts stay on clues.

var poster_id: String = ""
var frames: Array = []
var frame_index := 0
var clock := 0.0
var idle_fps := 2.0
var surprise_fps := 8.0
var surprising := false
var fired := false
var mesh: MeshInstance3D
var surface: StandardMaterial3D


func setup(id: String, frame_paths: Array, pos: Vector3, yaw: float) -> void:
	poster_id = id
	name = "MemePoster_" + id
	position = pos
	rotation.y = yaw
	for path in frame_paths:
		if ResourceLoader.exists(path):
			frames.append(load(path))
	mesh = MeshInstance3D.new()
	mesh.name = "Flyer"
	var quad := QuadMesh.new()
	quad.size = Vector2(0.58, 0.74)
	mesh.mesh = quad
	mesh.position.y = 1.58
	mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mesh.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
	surface = StandardMaterial3D.new()
	surface.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	surface.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR
	if not frames.is_empty():
		surface.albedo_texture = frames[0]
	surface.emission_enabled = true
	surface.emission = Color(0.96, 0.55, 0.16)
	surface.emission_energy_multiplier = 0.0
	mesh.material_override = surface
	add_child(mesh)


func _process(delta: float) -> void:
	if frames.size() < 2:
		return
	clock += delta
	var fps := surprise_fps if surprising else idle_fps
	if clock < 1.0 / fps:
		return
	clock = 0.0
	frame_index = (frame_index + 1) % frames.size()
	surface.albedo_texture = frames[frame_index]


func play_surprise(calm: bool) -> void:
	if fired or not is_inside_tree():
		return
	fired = true
	if calm:
		return
	surprising = true
	surface.emission_energy_multiplier = 2.2
	var tween := create_tween()
	tween.tween_interval(1.7)
	tween.tween_callback(_end_surprise)


func _end_surprise() -> void:
	surprising = false
	surface.emission_energy_multiplier = 0.0
