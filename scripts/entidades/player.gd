extends CharacterBody2D

@export var speed = 100

@onready var gerenciador: GerenciadorPosicional = get_node("../gerenciador_posicional")

@onready var componente: ComponentePosicional = get_node("componente_posicional")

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
	
func _ready() -> void:
	componente.gerenciador = gerenciador
	componente.atualizar_posicao()
	var registro_ativo = gerenciador.inserir_entidade(
		"teste",
		componente.grid_position_int,
		self
	)
	if registro_ativo:
		componente.confirmar_posicao()
	else:
		push_error("falha ao registrar player no sistema posicional.")
		
func _physics_process(delta: float) -> void:
	calculo_velocidade()
	move_and_slide()
	componente.sincronizar_posicao()
