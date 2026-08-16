extends Node2D

signal abrir_zoom(ruta:String)


signal cerrar_zoom

@onready var audio_manager: AudioManager = $AudioManager

@onready var encendedor: Sprite2D = $Encendedor
@export var encendedor_item : ItemData

const DIALOGO_INTERNO = preload("res://dialogues/Monologo_interno1.dialogue")
const INVENTARIO_ZOOM = preload("res://dialogues/InventarioEnZoom.dialogue")


var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_abajo = preload("res://imagenes/mouse_abajo.png")
var mouse_detalle = preload("res://imagenes/mouse_ojo.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueManager.show_dialogue_balloon(DIALOGO_INTERNO)
	if Global.encendedor_agarrado == true:
		$Encendedor.queue_free()
	else:
		pass
	Input.set_custom_mouse_cursor(mouse_default)
	add_to_group("zoomables")

func change_cursor_hand_abajo():
	Input.set_custom_mouse_cursor(mouse_abajo)

func change_cursor_hand_detalle():
	Input.set_custom_mouse_cursor(mouse_detalle)
	var mF = audio_manager.game_audio.pistaObjeto
	audio_manager._play_music(mF)
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(mouse_default)


func _on_area_2d_input_event(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		await get_tree().create_timer(0.5).timeout
		cerrar_zoom.emit()
		Global.nivel_actual = 2
		queue_free()
		
		
func agarrar_encendedor(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.encendedor_agarrado == false : 
			if Global.add_item(encendedor_item):
				Global.encendedor_agarrado = true
				var tween1 = create_tween()
				tween1.tween_property($Encendedor, "modulate:a", 1.0, 0.4)
				tween1.tween_property($Encendedor, "scale", Vector2(0.18, 0.18), 0.5)
				tween1.tween_property($Encendedor, "modulate:a", 0.0, 1.0)
				
				await get_tree().create_timer(2).timeout
				
			
				
				
				cerrar_zoom.emit()
		
			
		
		
