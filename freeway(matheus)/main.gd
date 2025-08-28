extends Node
const CENA_CARROS = preload("res://carros.tscn")
var pistas_rapidas = [104, 272, 488]
var pistas_lentas = [160, 216, 324, 384, 438, 544, 600]
var score = 0
@export var player_id = 1
func _ready():
	$tema.play()
	$HUD/Mensagem.text = ""
	$HUD/Button.hide()
	randomize()
	
func _on_timer_carros_rapido_timeout() -> void:
	var novo_carro = CENA_CARROS.instantiate()
	add_child(novo_carro)
	var pista = pistas_rapidas[randi() % pistas_rapidas.size()]
	novo_carro.position = Vector2(-10, pista)
	novo_carro.linear_velocity.x = randf_range(700, 710)
	novo_carro.linear_damp = -1

func _on_timer_carros_lentos_timeout() -> void:
	var novo_carro = CENA_CARROS.instantiate()
	add_child(novo_carro)
	var pista = pistas_lentas[randi() % pistas_lentas.size()]
	novo_carro.position = Vector2(-10, pista)
	novo_carro.linear_velocity.x = randf_range(300, 310)
	novo_carro.linear_damp = -1
func _on_player_pontua() -> void:
	if (player_id == 1):
		score += 1
		if score >= 10:
			$tema.stop()
			$ganhou.play()
			$TimerCarrosRapido.stop()
			$TimerCarrosLentos.stop()
			$HUD/Mensagem.text = "Player 1 Ganhou!"
			$HUD/Button.show()
		else:
			$HUD/Placar.text = str(score)
			$ponto.play()
			
func _on_hud_reinicia() -> void:
	score = 0
	$Player.position = $Player.posicao_inicial
	$Player2.position = $Player.posicao_inicial
	$tema.play()
	$TimerCarrosRapido.start()
	$TimerCarrosLentos.start()
	$HUD/Mensagem.text = ""
	$HUD/Placar.text = "0"
	$HUD/Placar2.text = "0"
	$HUD/Button.hide()
