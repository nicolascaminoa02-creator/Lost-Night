extends Panel


const MOUSE_DEFAULT = preload("uid://sdh47bh5xvml")
const MOUSE_ABAJO = preload("uid://badyto6gpsl8e")

@onready var grid: GridContainer = $MarginContainer/GridContainer

var slots: Array[ItemSlot] = []

func _ready() -> void:
	Input.set_custom_mouse_cursor(MOUSE_DEFAULT, Input.CURSOR_ARROW)
	Input.set_custom_mouse_cursor(MOUSE_ABAJO, Input.CURSOR_FORBIDDEN)
	Input.set_custom_mouse_cursor(MOUSE_ABAJO, Input.CURSOR_CAN_DROP)
	Input.set_custom_mouse_cursor(MOUSE_DEFAULT, Input.CURSOR_DRAG)
	
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	for child in grid.get_children():
		if child is ItemSlot:
			slots.append(child)
	
	cargar_inventario()

func cargar_inventario():
	for i in range(slots.size()):
		if i < Global.inventory.size():
			slots[i].item = Global.inventory[i]
		else:
			slots[i].item = null


var data_bk
func _notification(what: int) -> void:
	if what == Node.NOTIFICATION_DRAG_BEGIN:
		data_bk = get_viewport().gui_get_drag_data()
	if what == Node.NOTIFICATION_DRAG_END:
		if not is_drag_successful():
			if data_bk:
				data_bk.icon.show()
				data_bk = null 
