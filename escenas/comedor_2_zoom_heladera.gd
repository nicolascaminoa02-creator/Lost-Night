extends Node2D
@onready var billetera: Sprite2D = $Billetera
@export var billetera_item : ItemData

@onready var llaves: Sprite2D = $Llaves
@export var llaves_item : ItemData

@onready var puchos: Sprite2D = $Llaves
@export var puchos_item : ItemData

@onready var audio_manager: AudioManager = $AudioManager

const ENTER_INVENTARIO = preload("uid://nd2v8h58g07s")

signal cerrar_zoom

var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_abajo = preload("res://imagenes/mouse_abajo.png")
var mouse_detalle = preload("res://imagenes/mouse_ojo.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	if Global.llaves_agarradas == true:
		$Llaves.queue_free()
	
	if Global.billetera_agarrada == true:
		$Billetera.queue_free()
	
	if Global.puchos_agarrados == true:
		$Puchos.queue_free()
	Input.set_custom_mouse_cursor(mouse_default)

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
		
		queue_free()
		
func agarrar_llaves(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.llaves_agarradas == false : 
			if Global.add_item(llaves_item):
				Global.llaves_agarradas = true
				var tween1 = create_tween()
				tween1.tween_property($Llaves, "modulate:a", 1.0, 0.4)
				tween1.tween_property($Llaves, "scale", Vector2(0.18, 0.18), 0.5)
				tween1.tween_property($Llaves, "modulate:a", 0.0, 1.0)
				DialogueManager.show_dialogue_balloon(ENTER_INVENTARIO)
				await get_tree().create_timer(2).timeout
				
			
				
				
				cerrar_zoom.emit()
				

func agarrar_billetera(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.billetera_agarrada == false :
			if Global.add_item(billetera_item):
				Global.billetera_agarrada = true
				var tween1 = create_tween()
				tween1.tween_property($Billetera, "modulate:a", 1.0, 0.4)
				tween1.tween_property($Billetera, "scale", Vector2(0.18, 0.18), 0.5)
				tween1.tween_property($Billetera, "modulate:a", 0.0, 1.0)
				
				await get_tree().create_timer(2).timeout
				
				cerrar_zoom.emit()
				
			
func agarrar_puchos(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.puchos_agarrados == false :
			if Global.add_item(puchos_item):
				Global.puchos_agarrados = true
				var tween1 = create_tween()
				tween1.tween_property($Puchos, "modulate:a", 1.0, 0.4)
				tween1.tween_property($Puchos, "scale", Vector2(0.18, 0.18), 0.5)
				tween1.tween_property($Puchos, "modulate:a", 0.0, 1.0)
				
				await get_tree().create_timer(3).timeout
				
				cerrar_zoom.emit()
			
		
