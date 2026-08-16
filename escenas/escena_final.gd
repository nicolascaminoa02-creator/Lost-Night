extends Node2D
##@onready var sfx_click: AudioStreamPlayer2D = $sfx_click
@onready var audio_manager: AudioManager = $AudioManager

@export var niveles : Array[PackedScene]

var _nivel_instanciado : Node

var mouse_default = preload("res://imagenes/mouse_default.png")


#que arranque ya con el mouse default 
func _ready() -> void:
	Input.set_custom_mouse_cursor(mouse_default)
	print("el nivel final es:", Global.nivel_final)
	_crear_nivel_final(Global.nivel_final)
	var mF = audio_manager.game_audio.musicaFinal
	audio_manager._play_music(mF)
	

func _crear_nivel_final(numero_nivel_final : int):
	_nivel_instanciado = niveles[numero_nivel_final - 1].instantiate()
	add_child(_nivel_instanciado)
	Global.nivel_final = numero_nivel_final
	
	
	
func _eliminar_nivel():
	if is_instance_valid(_nivel_instanciado):
		_nivel_instanciado.queue_free()
	_nivel_instanciado = null
	
	
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(mouse_default)


func _process(delta):
	pass
