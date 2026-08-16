extends Sprite2D

var color_objeto = 2

func _ready() -> void:
	var tween1 = create_tween()
	tween1.tween_property($".", "modulate:a", 0.0, 0.01)

func _process(delta: float) -> void:
	if color_objeto == Global.color_actual:
		self.visible = true 
	else:
		self.visible = false
