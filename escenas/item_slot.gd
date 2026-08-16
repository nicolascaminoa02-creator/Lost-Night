extends Panel
class_name ItemSlot

@onready var icon: TextureRect = $icon
@export var item : ItemData :
	set(value):
		item = value
		if is_node_ready() and item:
			update_ui()

func _ready() -> void:
	update_ui()

func update_ui() -> void:
	if not item:
		icon.texture = null
		return
	
	icon.texture = item.icon
	tooltip_text = item.item_name
	


func _get_drag_data(_at_position: Vector2) -> Variant:
	if not item:
		return
	
	var preview = duplicate()
	
	 
	set_drag_preview(preview)
	icon.hide()
	return self
	
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return true
	
func _drop_data(at_position: Vector2, data: Variant) -> void:
	var tmp = item
	item = data.item
	data.item = tmp
	icon.show()
	data.icon.show()
	update_ui()
	data.update_ui()
	
