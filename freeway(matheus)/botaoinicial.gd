extends Button

signal play

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://main_1_player.tscn")
