class_name GerenciadorPosicional
extends Node

var grids = {}

var entidades = {}

@export var tamanho_celula: int = 32

func criar_grid(num_de_linhas: int, num_de_colunas: int,nome_grid: String):	
	if num_de_linhas <= 0 or num_de_colunas <= 0:
		return false
	if grids.has(nome_grid):
		return false
	else:
		var grid = []
		for y in range(num_de_linhas):
			var linha = []
			for x in range(num_de_colunas):
				linha.append(null)
			grid.append(linha)
		grids[nome_grid] = grid
		return true 

func consultar_disponibilidade(nome_grid: String, linha_coluna: Vector2i):
	if validar_posicao(nome_grid, linha_coluna):
		if grids[nome_grid][linha_coluna.y][linha_coluna.x] == null:
			return true
		else:
			return false
	else:
		return false

func desocupar_celula(nome_grid: String, linha_coluna: Vector2i, entidade: Object):
	if validar_posicao(nome_grid, linha_coluna):
		if consultar_entidade(nome_grid, linha_coluna) == entidade:
			grids[nome_grid][linha_coluna.y][linha_coluna.x] = null
			return true
		else:
			return false
	else:
		return false

func desregistrar_entidade(entidade: Object):
	if not entidades.has(entidade):
		return false
	var grid_atual = entidades[entidade]["grid"]
	var posicao_atual = entidades[entidade]["posicao"]
	if desocupar_celula(grid_atual, posicao_atual, entidade):
		entidades.erase(entidade)
	else:
		return false
	return true

func inserir_entidade(nome_grid: String, linha_coluna: Vector2i, entidade: Object):
	if entidades.has(entidade):
		return false 
	if consultar_disponibilidade(nome_grid, linha_coluna):
		grids[nome_grid][linha_coluna.y][linha_coluna.x] = entidade
		entidades[entidade] = {
				"grid": nome_grid,
				"posicao": linha_coluna 
		}
		return true
	else:	
		return false

func consultar_entidade(nome_grid: String, linha_coluna: Vector2i):
	if not validar_posicao(nome_grid, linha_coluna):
		return null
	else:
		return grids[nome_grid][linha_coluna.y][linha_coluna.x]

func movimentar_entidade(entidade: Object, destino: Vector2i):	
	if not entidades.has(entidade):
		return false
	var posicao_atual = entidades[entidade]["posicao"]
	if posicao_atual == destino:
		return false
	var grid_atual = entidades[entidade]["grid"]
	if consultar_disponibilidade(grid_atual, destino):
		if desocupar_celula(grid_atual, posicao_atual, entidade):
			grids[grid_atual][destino.y][destino.x] = entidade
			entidades[entidade]["posicao"] = destino
			return true
		else:
			return false 
	else: 
		return false

func validar_posicao(nome_grid: String, linha_coluna: Vector2i):
	if not grids.has(nome_grid):
		return false
	if linha_coluna.y < 0 or linha_coluna.y >= grids[nome_grid].size():
		return false
	if linha_coluna.x < 0 or linha_coluna.x >= grids[nome_grid][linha_coluna.y].size():
		return false
	return true

func transferir_entidade(entidade: Object, posicao_destino: Vector2i, grid_destino: String):
	if not validar_posicao(grid_destino, posicao_destino):
		return false 
	if not entidades.has(entidade):
		return false 
	if not consultar_disponibilidade(grid_destino, posicao_destino):
		return false 
	var grid_atual = entidades[entidade]["grid"]
	var posicao_atual = entidades[entidade]["posicao"] 
	if not desocupar_celula(grid_atual, posicao_atual, entidade):
		return false
	grids[grid_destino][posicao_destino.y][posicao_destino.x] = entidade
	entidades[entidade]["grid"] = grid_destino
	entidades[entidade]["posicao"] = posicao_destino 
	return true

func _ready() -> void:
	criar_grid(20,20,"teste")
	pass
