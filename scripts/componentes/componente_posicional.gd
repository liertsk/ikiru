class_name ComponentePosicional
extends Node

var entidade

var gerenciador 

var grid_position_int = Vector2i(0,0)
var last_grid_position_int = Vector2i(0,0)

func atualizar_posicao():
	var grid_position_float = Vector2(entidade.global_position.x/gerenciador.tamanho_celula,entidade.global_position.y/gerenciador.tamanho_celula) 
	grid_position_int = Vector2i(floori(grid_position_float.x), floori(grid_position_float.y))

func mudou_de_celula() -> bool:
	return grid_position_int != last_grid_position_int

func confirmar_posicao():
	last_grid_position_int = grid_position_int

func sincronizar_posicao():
	atualizar_posicao()
	if not mudou_de_celula():
		return true
	if gerenciador.movimentar_entidade(entidade, grid_position_int):
		confirmar_posicao()
		return true
	return false

func _ready() -> void:
	entidade = get_parent()
