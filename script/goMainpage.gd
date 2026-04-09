extends Container


func _on_link_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/MainMenu.tscn")
