extends Node2D

@onready var score_label = $score
@onready var canvas = $GameOverUI
@onready var timer_label = $timer_display
@onready var bomba_original = $bomb

var points = 0
var tempo: float = 0.0
var rodando: bool = true

var spawnou_10s = false
var ultimo_reposicionamento: float = 0.0
var indice_bomba: int = 0
var lista_bombas = []

func _ready():
	lista_bombas.append(bomba_original)  # adiciona a bomba original na lista

func _process(delta):
	if rodando:
		tempo += delta
		timer_label.text = formatar_tempo(tempo)
		verificar_dificuldade()

func verificar_dificuldade():
	# Após 10 segundos: spawna +1 bomba
	if tempo >= 10.0 and not spawnou_10s:
		spawnou_10s = true
		spawnar_bomba()

	# A cada 5 segundos: reposiciona uma bomba por vez
	if tempo - ultimo_reposicionamento >= 5.0:
		ultimo_reposicionamento = tempo
		reposicionar_proxima_bomba()

func reposicionar_proxima_bomba():
	if lista_bombas.size() == 0:
		return
	var bomba = lista_bombas[indice_bomba]
	bomba.position = Vector2(randf_range(0, 700), randf_range(0, 350))
	indice_bomba = (indice_bomba + 1) % lista_bombas.size()  # alterna entre as bombas

func spawnar_bomba():
	var nova = bomba_original.duplicate()
	nova.position = Vector2(randf_range(0, 700), randf_range(0, 350))
	add_child(nova)
	lista_bombas.append(nova)  # adiciona na lista

func formatar_tempo(t: float) -> String:
	var minutos = int(t) / 60
	var segundos = int(t) % 60
	return "Tempo: %02d:%02d" % [minutos, segundos]

func game_over():
	print("Entrou na func game over")
	rodando = false
	get_tree().paused = true

func add_points():
	print("catou a estrela")
	points += 1
	score_label.text = "Score: " + str(points)
