extends Node
## One-shot look-and-proximity surprises for the three station flyers.

const PROXIMITY := 3.35
const LOOK_DOT := 0.72

var posters: Array = []
var audio
var reduce_effects := false


func setup(poster_nodes: Array, ambient) -> void:
	posters = poster_nodes
	audio = ambient


func _process(_delta: float) -> void:
	var host := get_parent()
	if host == null or host.get("state") != "playing" or host.get("player") == null:
		return
	if posters.is_empty():
		return
	var camera: Camera3D = host.player.camera
	if camera == null:
		return
	var origin := camera.global_position
	var forward := -camera.global_transform.basis.z
	for poster in posters:
		if poster == null or poster.fired or poster.mesh == null:
			continue
		var toward: Vector3 = poster.mesh.global_position - origin
		var distance := toward.length()
		if distance > PROXIMITY or distance < 0.12:
			continue
		if forward.dot(toward / distance) < LOOK_DOT:
			continue
		poster.play_surprise(reduce_effects)
		if not reduce_effects and audio != null and audio.has_method("surprise_sting"):
			audio.surprise_sting()
