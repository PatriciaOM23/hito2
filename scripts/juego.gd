extends Node2D

var frutas := 0
var vidas_mostradas := 3

@onready var marcador: Label = $Interfaz/Frutas
@onready var personaje: CharacterBody2D = $Personaje
@onready var musica_fondo = $MusicaFondo
func _ready() -> void:
	if not musica_fondo.playing:
		musica_fondo.play()
	vidas_mostradas = personaje.vidas
	actualizar_marcador()

func _on_fresa_recogida() -> void:
	frutas += 1
	actualizar_marcador()

func _on_personaje_vidas_cambiadas(vidas_actuales: int) -> void:
	vidas_mostradas = vidas_actuales
	actualizar_marcador()
	if vidas_actuales == 0:
		get_tree().change_scene_to_file("res://escenas/final.tscn")

		

func actualizar_marcador() -> void:
	marcador.text = "Frutas: " + str(frutas) + " | Vidas: " + str(vidas_mostradas)
