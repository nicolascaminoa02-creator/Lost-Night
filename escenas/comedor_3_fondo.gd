extends Node2D
@onready var botella: Sprite2D = $Botella
@export var botella_item : ItemData

@onready var fondo: Sprite2D = $Sprite2D

@onready var audio_manager: AudioManager = $AudioManager

var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_detalle = preload("res://imagenes/mouse_ojo.png")

const DIALOGO_INTERNO = preload("res://dialogues/Monologo_interno2.dialogue")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	DialogueManager.show_dialogue_balloon(DIALOGO_INTERNO)
	if Global.botella_agarrada == true:
		$Botella.queue_free()
	
	Input.set_custom_mouse_cursor(mouse_default)
	


func change_cursor_hand_detalle():
	Input.set_custom_mouse_cursor(mouse_detalle)
	var mF = audio_manager.game_audio.pistaObjeto
	audio_manager._play_music(mF)
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(mouse_default)

func agarrar_botella(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.botella_agarrada == false : 
			if Global.add_item(botella_item):
				Global.botella_agarrada = true
				var tween1 = create_tween()
				tween1.tween_property($Botella, "modulate:a", 1.0, 0.4)
				tween1.tween_property($Botella, "scale", Vector2(0.22, 0.22), 0.5)
				tween1.tween_property($Botella, "modulate:a", 0.0, 1.0)
				
				await get_tree().create_timer(2).timeout
				if Global.color_actual == $Botella.color_objeto:
					botella.queue_free()
				
			
				
