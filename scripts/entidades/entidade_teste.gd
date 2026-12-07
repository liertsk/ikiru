extends StaticBody2D

@onready var gerenciador: GerenciadorPosicional = get_node("../gerenciador_posicional")
@onready var componente: ComponentePosicional = get_node("componente_posicional")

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
		push_error("falha no registro da entidade teste.")
