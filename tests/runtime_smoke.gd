extends SceneTree
## Run with: godot --headless --path . --script res://tests/runtime_smoke.gd
## Logic route only; still playtest navigation, visuals, sound, and real touch hardware.

## World-space footprint each imported track module must land in once _rebase() and the
## wrapper scale have been applied: [min x, max x, min z, max z]. Mirrors tests/test_railway.py.
## Laid gauge 1.680 m (Indian broad gauge), rail top 0.280 m, 11.200 m modules from z -33.6.
const LAID_TRACK := [
	[7.02, 8.98, -33.6, -22.4],
	[6.561, 9.439, -22.4, -11.2],
	[6.60, 9.40, -11.2, 0.00]
]


func _initialize() -> void:
	call_deferred("run_route")


func require(condition: bool, message: String) -> void:
	if not condition:
		push_error("ROUTE TEST: " + message)
		quit(1)


func check_railway(scene: Node) -> void:
	var railway: Node3D = scene.world["railway"]
	require(railway.get_child_count() == LAID_TRACK.size(), "not every railway module instanced")
	var fallback: Node3D = railway.get_parent().get_node("ProceduralTrackFallback")
	require(not fallback.visible, "procedural fallback stayed visible with modules loaded")
	for index in railway.get_child_count():
		var track: Node3D = railway.get_child(index)
		var expected: Array = LAID_TRACK[index]
		var laid := laid_bounds(track)
		var rests := laid.position.y > -0.005 and laid.position.y < 0.005
		require(rests, "module %d does not rest on the bed: %s" % [index + 1, laid])
		require(absf(laid.end.y - 0.28) < 0.01, "module %d rail height wrong: %s" % [index + 1, laid])
		var on_bed := (
			absf(laid.position.x - float(expected[0])) < 0.01
			and absf(laid.end.x - float(expected[1])) < 0.01
		)
		require(on_bed, "module %d is off the track bed: %s" % [index + 1, laid])
		var on_line := (
			absf(laid.position.z - float(expected[2])) < 0.01
			and absf(laid.end.z - float(expected[3])) < 0.01
		)
		require(on_line, "module %d is off the running line: %s" % [index + 1, laid])
		for surface in track.find_children("*", "MeshInstance3D", true, false):
			var mesh: MeshInstance3D = surface
			require(mesh.material_override != null, "module %d needs the unshipped colormap" % index)
	var station: Node3D = railway.get_parent()
	if station.has_node("TracksideParapet"):
		var parapet: MultiMeshInstance3D = station.get_node("TracksideParapet")
		require(parapet.multimesh != null, "building kit parapet has no mesh")
		require(parapet.multimesh.instance_count == 6, "parapet instance count is wrong")
		require(parapet.material_override != null, "parapet needs the unshipped colormap")


func laid_bounds(track: Node3D) -> AABB:
	## Union of each MeshInstance3D AABB in **world** space. LAID_TRACK is also
	## world-space (x/z of the Platform 03 bed). Do not inverse the wrapper
	## transform: that compared local module metres against world metres.
	var total := AABB()
	var found := false
	for surface in track.find_children("*", "MeshInstance3D", true, false):
		var mesh: MeshInstance3D = surface
		if mesh.mesh == null:
			continue
		var world: AABB = mesh.global_transform * mesh.get_aabb()
		total = world if not found else total.merge(world)
		found = true
	return total


func collision_shape_of(body: Node) -> CollisionShape3D:
	var named := body.get_node_or_null("CollisionShape3D") as CollisionShape3D
	if named != null:
		return named
	var found: Array = body.find_children("*", "CollisionShape3D", false, false)
	if found.is_empty():
		return null
	return found[0] as CollisionShape3D


func require_unlocked(body: Node, label: String) -> void:
	require(body.collision_layer == 0, "%s collision_layer still blocking" % label)
	var shape := collision_shape_of(body)
	require(shape != null, "%s has no CollisionShape3D" % label)
	require(shape.disabled, "%s CollisionShape3D still enabled" % label)
	require(not body.visible, "%s mesh still visible" % label)


func run_route() -> void:
	var preview_resource: PackedScene = load("res://scenes/station_preview.tscn")
	require(preview_resource != null, "station preview scene did not load")
	var preview: Node3D = preview_resource.instantiate()
	root.add_child(preview)
	await process_frame
	var preview_station := preview.get_node_or_null("NirvaHalt") as Node3D
	require(preview_station != null, "station preview did not build its station")
	var preview_camera := preview.get_node_or_null("PreviewCamera") as Camera3D
	require(preview_camera != null and preview_camera.current, "station preview camera is not active")
	require(
		preview_station.get_node_or_null("TracksideParapet") is MultiMeshInstance3D,
		"station preview did not build the parapet"
	)
	require(
		preview_station.find_children("*", "OmniLight3D", true, false).size() == 4,
		"station preview did not build all four station lights"
	)
	require(
		preview_station.find_children("MemePoster_*", "Node3D", false, false).size() == 3,
		"station preview is missing meme posters"
	)
	preview.queue_free()
	await process_frame

	var scene = load("res://scenes/main.tscn").instantiate()
	root.add_child(scene)
	await process_frame
	require(scene.state == "title", "title did not open")
	require(scene.world["materials"]["floor"].albedo_texture != null, "wear texture missing")
	require(
		scene.world["door"].get_node_or_null("CollisionShape3D") != null,
		"gate CollisionShape3D is unnamed"
	)
	require(
		scene.world["entrance"].get_node_or_null("CollisionShape3D") != null,
		"entrance CollisionShape3D is unnamed"
	)
	require(scene.world["train"].get_node_or_null("Train03 loco") != null, "upgraded loco missing")
	check_railway(scene)
	scene.open_settings()
	require(scene.state == "settings" and scene.ui.settings_screen.visible, "title settings failed")
	scene.close_settings()
	require(scene.state == "title", "settings did not return to title")
	require(scene.world["posters"].size() == 3, "game is missing meme posters")
	require(
		scene.find_children("*", "OmniLight3D", true, false).size() == 4,
		"meme posters added extra OmniLights"
	)
	scene.start_game()
	require(scene.state == "reading", "intro should be readable")
	scene.close_document()
	var posters: Array = scene.world["posters"]
	require(posters[0].poster_id == "cat_rose", "waiting-room poster is not the cat with rose")
	require(posters[1].poster_id == "sideeye_dog", "maintenance poster is not the side-eye dog")
	require(posters[2].poster_id == "sad_cat", "platform poster is not the sad cat")
	scene.player.position = Vector3(-8.2, 0.08, 8.85)
	scene.player.rotation.y = -PI / 2.0
	scene.player.camera.rotation.x = 0.0
	await process_frame
	require(posters[0].fired, "waiting-room poster did not fire on look + proximity")
	require(scene.audio.sting_count == 1, "surprise sting did not play")
	await process_frame
	require(scene.audio.sting_count == 1, "waiting-room poster fired more than once")
	scene.set_reduce_effects(true)
	scene.player.position = Vector3(7.0, 0.08, 8.35)
	scene.player.rotation.y = -PI / 2.0
	scene.player.camera.rotation.x = 0.0
	await process_frame
	require(posters[1].fired, "maintenance poster did not fire while reduced")
	require(scene.audio.sting_count == 1, "reduced effects still played a sting")
	require(not posters[1].surprising, "reduced effects still flashed the flyer")
	scene.set_reduce_effects(false)
	scene.player.position = Vector3(0, 0.08, 8.7)
	scene.player.rotation.y = 0.0
	scene.ui.joystick.finger = 7
	scene.ui.joystick.value = Vector2(1, 0)
	scene.toggle_pause()
	require(scene.state == "paused" and not scene.player.active, "pause failed")
	require(scene.ui.joystick.finger == -1, "pause left a held touch stick")
	scene.resume_game()
	require(scene.state == "playing" and scene.player.active, "resume failed")
	scene.open_journal()
	require(scene.state == "reading", "journal failed")
	scene.close_document()
	scene.activate(scene.world["logbook"])
	scene.close_document()
	scene.activate(scene.world["timetable"])
	scene.close_document()
	require(scene.chapter == 2, "chapter 2 did not start")
	scene.activate(scene.world["monitor"])
	scene.close_document()
	scene.activate(scene.world["transcript"])
	scene.close_document()
	scene.activate(scene.world["clue"])
	scene.close_document()
	require(scene.chapter == 3, "chapter 3 did not start")
	scene.player.position = Vector3(0, 0.08, 1.8)
	scene.player.rotation.y = 0.0
	scene.player.camera.rotation.x = 0.0
	scene.player.ray.force_raycast_update()
	require(scene.player.ray.get_collider() == scene.world["door"], "gate not raycastable")
	scene.activate_switch("1")
	require(scene.sequence.size() == 0, "wrong switch did not reset")
	scene.activate_switch("3")
	scene.activate_switch("1")
	scene.activate_switch("2")
	require(scene.puzzle_solved, "correct order failed")
	scene.activate(scene.world["monitor"])
	scene.close_document()
	scene.activate(scene.world["door"])
	require(scene.door_open, "gate did not open")
	await process_frame
	await process_frame
	require_unlocked(scene.world["door"], "gate")
	scene.player.ray.force_raycast_update()
	require(scene.player.ray.get_collider() != scene.world["door"], "gate still blocks ray")
	scene.activate(scene.world["phone"])
	scene.close_document()
	require(scene.arrival_started and scene.chapter == 4, "train call failed")
	scene.activate(scene.world["override"])
	require(scene.override_cut, "speaker cut-off failed")
	await process_frame
	await process_frame
	require_unlocked(scene.world["entrance"], "entrance")
	await create_timer(6.2).timeout
	require(scene.state == "ending" and scene.ui.ending.visible, "ending did not display")
	print("ROUTE TEST PASS: title -> four chapters -> wrong/reset -> solution -> ending")
	quit(0)
