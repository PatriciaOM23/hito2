extends Control

@onready var musica_fondo = $MusicaMenu

func _on_boton_jugar_pressed() -> void:
	get_tree().change_scene_to_file("res://escenas/juego.tscn")
