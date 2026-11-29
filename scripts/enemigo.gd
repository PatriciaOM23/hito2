extends Area2D

@onready var temporizador: Timer = $Temporizador


func _on_body_entered(personaje: Node2D) -> void:
	while has_overlapping_bodies():
		if personaje != null and is_instance_valid(personaje) and personaje.has_method("recibir_danio"):
			personaje.recibir_danio(1)
		await temporizador.esperar(1.0)
