extends Node2D
const PUERTA_SALIDA_CON_TODOS_LOS_OBJETOS = preload("uid://dxd6ifmx5566v")
const PUERTA_SALIDA_CON_UN_PAR_DE_OBJETOS = preload("uid://thoj47u585tq")
const PUERTA_SALIDA_SIN_OBJETOS = preload("uid://xyt4ylr6y7vh")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.todosLosObjetos == false:
		DialogueManager.show_dialogue_balloon(PUERTA_SALIDA_SIN_OBJETOS)
		
	elif Global.todosLosObjetos == true:
		DialogueManager.show_dialogue_balloon(PUERTA_SALIDA_CON_TODOS_LOS_OBJETOS)
		await get_tree().create_timer(8).timeout
		Global.goto_scene("res://escenas/escena_final_1.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
		
