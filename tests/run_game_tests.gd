extends SceneTree
## Game-specific Godot 4.7.2 + Live Native Rust GDExtension End-to-End Test for The Cartographer's Wake.
## Run with: godot --headless --path . -s res://tests/run_game_tests.gd

func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	var failures: Array[String] = []
	var scene: PackedScene = load("res://scenes/main.tscn")
	if scene == null:
		failures.append("Failed to load res://scenes/main.tscn")
	else:
		var inst: Node = scene.instantiate()
		root.add_child(inst)
		await process_frame

		var runtime := root.get_node_or_null("ChronicleRuntime")
		if runtime == null or not runtime.is_native_rust_active():
			failures.append("Native Rust GDExtension (ChronicleWorldNode) must be active!")
		if runtime.active_world_id != "the_cartographers_wake":
			failures.append("Expected world_id 'the_cartographers_wake', got '%s'" % runtime.active_world_id)

		# Test Branching Dialogue -> Salt Song Clue -> Silent Sunken Causeway -> Plot Twist
		runtime.start_dialogue("mira_dock_chat")
		runtime.choose_dialogue_option("share_survey")
		runtime.move_to("southern_salt_cairn")
		runtime.set_time_slot("autumn_drift")
		var drift := ModTectonicDrift.new()
		root.add_child(drift)
		var rep: Dictionary = drift.bury_hearth_stone("southern_cairn", "northern_hearth_stone")
		var trigs: Array = rep.get("silent_triggers", [])
		if trigs.size() != 1 or trigs[0].get("mode") != "Intentional":
			failures.append("Expected Intentional Silent Trigger 'Rising of the Sunken Causeway', got: %s" % str(trigs))
		if not ("twist_forged_almanac" in rep.get("revealed_twists", [])):
			failures.append("Expected Plot Twist 'twist_forged_almanac' to fire")
		drift.queue_free()

		# Verify Save/Load roundtrip through live Rust engine
		var saved: String = runtime.export_save_json()
		if saved.length() < 20 or not runtime.import_save_json(saved):
			failures.append("Save/Load JSON roundtrip failed")

		inst.queue_free()

	if failures.is_empty():
		print("[The Cartographer's Wake | Godot 4.7.2 + LIVE RUST] ALL TESTS PASSED!")
		quit(0)
	else:
		for f in failures:
			push_error("[The Cartographer's Wake TEST FAIL] %s" % f)
		quit(1)
