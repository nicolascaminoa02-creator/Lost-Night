extends ColorRect


func _ready():
	Global.color_changed.connect(update_color)
	update_color(Global.color_actual)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func update_color(color_index):
	material.set_shader_parameter("active_color", color_index)
	
	
