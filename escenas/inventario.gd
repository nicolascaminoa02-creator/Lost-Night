extends Control

signal cerrar_zoom

@onready var audio_manager: AudioManager = $AudioManager

var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_abajo = preload("res://imagenes/mouse_abajo.png")

func _ready() -> void:
	queue_redraw()
	Input.set_custom_mouse_cursor(mouse_default)

func change_cursor_hand_abajo():
	Input.set_custom_mouse_cursor(mouse_abajo)
	print("el mouse entro acá")
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(mouse_default)
	


func _on_area_2d_input_event(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		await get_tree().create_timer(0.5).timeout
		
		cerrar_zoom.emit()
		queue_free()
		
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		
		
		var cI = audio_manager.game_audio.cerrarInventario
		audio_manager._play_sound(cI)
		await get_tree().create_timer(1.5).timeout
		cerrar_zoom.emit()
		Global.mochilaAbierta = false
		queue_free()
