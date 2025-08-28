extends Area2D
@export var speed = 100
@export var player_id = 1
var screen_size
var posicao_inicial = Vector2(640, 690)

signal pontua

func _ready():
	screen_size = get_viewport_rect().size

func _process(delta):

	var velocity = Vector2()
	if (player_id == 1):
		if Input.is_action_pressed("ui_up"):
			velocity.y -= 1
		if Input.is_action_pressed("ui_down"):
			velocity.y += 1
		if Input.is_action_pressed("ui_left"):
			velocity.x -= 1
		if Input.is_action_pressed("ui_right"):
			velocity.x += 1

	velocity = velocity.normalized() * speed
	if velocity.length() > 0:
		$animacao.play()
	else:
		$animacao.animation = "parado"
	if velocity.y > 0:
		$animacao.animation = "baixo"
	elif velocity.y < -1 :
		$animacao.animation = "cima"
	if velocity. x > 0:
		$animacao.animation = "direita"
	elif velocity.x < -1:
		$animacao.animation = "esquerda"
	position += velocity * delta
	position.y = clamp(position.y, 0, screen_size.y)
	
func _on_body_entered(body: Node2D) -> void:
	if body.name == "LinhadeChegada":
		emit_signal("pontua")
		print("chegada")
	else:
		$Audio.play()
	position = posicao_inicial
