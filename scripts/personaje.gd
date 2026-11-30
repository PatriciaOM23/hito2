extends CharacterBody2D

signal vidas_cambiadas(vidas_actuales)

@onready var sprite = $Imagen
@onready var temporizador = $Temporizador
@onready var reproductor_pasos = $Pasos
@onready var reproductor_caida = $Caida
@onready var reproductor_danio = $Danio
@onready var reproductor_muerte = $Muerte

var velocidad_andar = 150.0
var gravedad = 600.0
var fuerza_salto = 300.0
var vidas = 3
var invulnerable = false
var estaba_en_suelo = false
var muriendo = false

func _physics_process(delta: float) -> void:
	if muriendo:
		return
		
	if not is_on_floor():
		velocity.y += gravedad * delta
	if Input.is_action_just_pressed("saltar") and is_on_floor():
		velocity.y = -fuerza_salto

	var direccion = Input.get_axis("mover_izquierda", "mover_derecha")
	velocity.x = direccion * velocidad_andar
	if direccion < 0:
		sprite.flip_h = true
	elif direccion > 0:
		sprite.flip_h = false
	move_and_slide()
	var margen = 16.0
	var ancho_pantalla = 1155.0
	position.x = clamp(position.x, margen, ancho_pantalla - margen)
	position.y = clamp(position.y, margen, 602.0)

	if not is_on_floor():
		if velocity.y < 0:
			sprite.play("saltar")
		else:
			sprite.play("caer")
	elif direccion != 0:
		sprite.play("andar")
	else:
		sprite.play("quieto")

	var en_suelo = is_on_floor()

	if en_suelo and not estaba_en_suelo:
		reproductor_caida.play()

	if en_suelo:
		if direccion != 0:
			reproductor_pasos.pitch_scale = 1.3
			if not reproductor_pasos.playing:
				reproductor_pasos.play()
		elif reproductor_pasos.playing:
			reproductor_pasos.stop()
	else:
		if reproductor_pasos.playing:
			reproductor_pasos.stop()

	estaba_en_suelo = en_suelo


func recibir_danio(danio: int) -> void:
	if not invulnerable and not muriendo:
		invulnerable = true
		if reproductor_pasos.playing:
			reproductor_pasos.stop()

		vidas -= danio
		if vidas < 0:
			vidas = 0
		vidas_cambiadas.emit(vidas)

		if vidas <= 0:
			muriendo = true
			set_physics_process(false)
			sprite.visible = false
			reproductor_muerte.play()
			await reproductor_muerte.finished
			get_tree().change_scene_to_file("res://escenas/final.tscn")
			queue_free()
		else:
			reproductor_danio.play()
			sprite.modulate = Color(1, 1, 1, 0.4)
			await temporizador.esperar(0.5)
			sprite.modulate = Color(1, 1, 1, 1)
			invulnerable = false
