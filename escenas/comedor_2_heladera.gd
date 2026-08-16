extends Node2D

signal abrir_zoom(ruta:String)

var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_detalle = preload("res://imagenes/mouse_ojo.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_custom_mouse_cursor(mouse_default)
	add_to_group("zoomables")

func change_cursor_hand_detalle():
	Input.set_custom_mouse_cursor(mouse_detalle)
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(mouse_default)


func _on_area_2d_input_event(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		await get_tree().create_timer(0.5).timeout
		
		abrir_zoom.emit("res://escenas/comedor_2_zoom_heladera.tscn")
		
