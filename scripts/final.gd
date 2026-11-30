extends Control
	
func _on_boton_reintentar_pressed() -> void:
	get_tree().change_scene_to_file("res://escenas/juego.tscn")
