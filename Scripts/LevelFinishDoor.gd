extends Area2D

@export var next_scene: PackedScene

func _on_body_entered(body):
	if body.is_in_group("Player"):
		get_tree().call_group("Player", "death_tween")
		AudioManager.level_complete_sfx.play()

		var config = ConfigFile.new()
		config.load("user://save.cfg")

		if next_scene.resource_path.ends_with("Level_02.tscn"):
			config.set_value("game", "level", 2)

		elif next_scene.resource_path.ends_with("Level_03.tscn"):
			config.set_value("game", "level", 3)

		config.save("user://save.cfg")

		SceneTransition.load_scene(next_scene)
