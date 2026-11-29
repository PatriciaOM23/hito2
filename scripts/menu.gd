extends Control

@onready var musica_fondo = $MusicaMenu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not musica_fondo.playing:
		musica_fondo.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_boton_jugar_pressed() -> void:
	get_tree().change_scene_to_file("res://escenas/juego.tscn")
