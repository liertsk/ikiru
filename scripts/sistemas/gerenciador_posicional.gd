extends Node2D

var grids = {}

func criar_grid(num_de_linhas: int, num_de_colunas: int,nome_grid: String):
	var grid = []
	for y in range(num_de_linhas):
		var linha = []
		for x in range(num_de_colunas):
			linha.append(null)
		grid.append(linha)
	grids[nome_grid] = grid

func consultar_disponibilidade(nome_grid: String, linha_coluna: Vector2i):
	var disponibilidade: bool
	if grids[nome_grid][linha_coluna.y][linha_coluna.x] == null:
		disponibilidade = true
		return disponibilidade
	else:
		disponibilidade = false
		return disponibilidade

func liberar_espaco(nome_grid: String, linha_coluna: Vector2i,entidade: Object):
	if grids[nome_grid][linha_coluna.y][linha_coluna.x] == entidade:
		grids[nome_grid][linha_coluna.y][linha_coluna.x] = null

func inserir_entidade(nome_grid: String, linha_coluna: Vector2i, entidade: Object):
	if consultar_disponibilidade(nome_grid, linha_coluna):
		grids[nome_grid][linha_coluna.y][linha_coluna.x] = entidade
		return true
	else:	
		return false

func consultar_entidade(nome_grid: String, linha_coluna: Vector2i):
	return grids[nome_grid][linha_coluna.y][linha_coluna.x]

func _ready() -> void:
	var player = get_node("../../Player")
	var entidade_teste = get_node("../../entidade_teste")
	criar_grid(15,20,"casa")
	if inserir_entidade("casa",Vector2i(2,1),player):
		print("Ocupacao realizada")
	print(consultar_disponibilidade("casa",Vector2i(2,1)))
	if inserir_entidade("casa", Vector2i(2, 1), entidade_teste):
		print("Segunda ocupação realizada")
	else:
		print("Segunda ocupação recusada")
	liberar_espaco("casa", Vector2i(2, 1),player)
	print( consultar_entidade("casa",Vector2i(2,1)) )
	print(consultar_disponibilidade("casa",Vector2i(2,1)))
	if inserir_entidade("casa",Vector2i(2,1),entidade_teste):
		print("Ocupacao realizada")
	print( consultar_entidade("casa",Vector2i(2,1)) )
	pass
