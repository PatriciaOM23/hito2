extends Area2D


func _on_body_entered(cuerpo) -> void:
	print("Ha tocado FrutaFinal: ", cuerpo.name)
	if cuerpo.name == "Personaje":
		get_tree().change_scene_to_file("res://escenas/final.tscn")
