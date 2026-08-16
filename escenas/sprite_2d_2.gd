extends Sprite2D


func _ready() -> void:
	var tween1 = create_tween()
	tween1.tween_property($".", "modulate:a", 0.0, 2)
