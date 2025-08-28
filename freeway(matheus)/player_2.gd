extends Area2D
@export var speed = 100
@export var player_id2 = 2
var screen_size
var posicao_inicial = Vector2(640, 690)

signal pontua2

func _ready():
	screen_size = get_viewport_rect().size

func _process(delta):
	var velocity = Vector2()

	if (player_id2 == 2):
		if Input.is_action_pressed("cima"):
			velocity.y -= 1
		if Input.is_action_pressed("baixo"):
			velocity.y += 1
		if Input.is_action_pressed("esquerda"):
			velocity.x -= 1
		if Input.is_action_pressed("direita"):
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
		
	position += velocity * delta
	position.y = clamp(position.y, 0, screen_size.y)
	
func _on_body_entered(body: Node2D) -> void:
	if body.name == "LinhadeChegada":
		emit_signal("pontua2")
		print("chegada")
	else:
		$Audio.play()
	position = posicao_inicial
