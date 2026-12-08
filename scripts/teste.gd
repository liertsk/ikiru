extends Node

@onready var gerenciador = $gerenciador_posicional
@onready var player = $Player
@onready var entidade_teste = $entidade_teste


func _ready() -> void:
	print("\n========== TESTES POSICIONAIS ==========\n")

	testar_registro_inicial()
	testar_componente_em_entidades()
	testar_movimentacao()
	testar_ocupacao()
	testar_registro_duplicado()

	print("\n========== FIM DOS TESTES ==========\n")


func resultado(nome: String, passou: bool) -> void:
	if passou:
		print("[PASSOU] ", nome)
	else:
		print("[FALHOU] ", nome)


func testar_registro_inicial() -> void:
	var componente_player = player.get_node("componente_posicional")
	var componente_teste = entidade_teste.get_node("componente_posicional")

	var player_registrado = gerenciador.consultar_entidade(
		"teste",
		componente_player.grid_position_int
	) == player

	var entidade_registrada = gerenciador.consultar_entidade(
		"teste",
		componente_teste.grid_position_int
	) == entidade_teste

	resultado(
		"Registro inicial das entidades",
		player_registrado and entidade_registrada
	)


func testar_componente_em_entidades() -> void:
	var componente_player = player.get_node_or_null("componente_posicional")
	var componente_teste = entidade_teste.get_node_or_null("componente_posicional")

	resultado(
		"Componente funciona em diferentes entidades",
		componente_player != null and componente_teste != null
	)


func testar_movimentacao() -> void:
	var componente_player = player.get_node("componente_posicional")
	var origem = componente_player.grid_position_int
	var destino = origem + Vector2i(1, 0)

	var movimentou = gerenciador.movimentar_entidade(player, destino)

	if movimentou:
		gerenciador.movimentar_entidade(player, origem)

	resultado("Movimentação para célula livre", movimentou)


func testar_ocupacao() -> void:
	var componente_teste = entidade_teste.get_node("componente_posicional")
	var posicao_ocupada = componente_teste.grid_position_int

	var movimentou = gerenciador.movimentar_entidade(player, posicao_ocupada)

	resultado("Recusa de ocupação de célula ocupada", not movimentou)


func testar_registro_duplicado() -> void:
	var componente_player = player.get_node("componente_posicional")
	var posicao = componente_player.grid_position_int

	var registro = gerenciador.inserir_entidade("teste", posicao, player)

	resultado("Proteção contra registro duplicado", not registro)
