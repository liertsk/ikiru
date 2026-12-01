extends CharacterBody2D

@export var speed = 100

var grid_position_float = Vector2(0.0,0.0)
var grid_position_int = Vector2i(0,0)
var last_grid_position_int = Vector2i(0,0)
var muda_celula:bool = false

func direcao_do_movimento():
	var quant = int(Input.is_action_pressed("cima")) + int(Input.is_action_pressed("baixo")) + int(Input.is_action_pressed("esquerda")) + int(Input.is_action_pressed("direita"))
	
	if quant > 1:
		return Vector2.ZERO	
	else:	
		if Input.is_action_pressed("cima"):
			return Vector2(0, -1)
			
			
		elif Input.is_action_pressed("baixo"):
			return Vector2(0, +1)	
			
		elif Input.is_action_pressed("esquerda"):
			return Vector2(-1, 0)
			
		elif Input.is_action_pressed("direita"):
			return Vector2(+1, 0)
			
		else: return Vector2.ZERO

func calculo_velocidade():
	velocity = speed * direcao_do_movimento() 

func atualizacao_posicao_grid():
	grid_position_float = Vector2(global_position.x/32,global_position.y/32) 
	grid_position_int = Vector2i(floori(grid_position_float.x), floori(grid_position_float.y))
	
func _ready() -> void:
	atualizacao_posicao_grid()
	last_grid_position_int = grid_position_int
	#print("Position: ", position)
	#print("Global position: ", global_position)
	#print("Grid: ", grid_position_int)
	#print("Last grid: ", last_grid_position_int)
func _process(delta: float) -> void:
	pass	
func _physics_process(delta: float) -> void:
	calculo_velocidade()
	move_and_slide()
	atualizacao_posicao_grid()
	if last_grid_position_int != grid_position_int:
		muda_celula = true
		print("Mudou de célula: ", last_grid_position_int, " -> ", grid_position_int)
		last_grid_position_int = grid_position_int
	else:
		muda_celula = false 
