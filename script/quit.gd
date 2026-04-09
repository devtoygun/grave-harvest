extends Button


func _on_pressed() -> void:
	print("Oyun kapatılıyor...")
	get_tree().quit()
