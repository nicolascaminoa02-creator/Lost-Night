extends Node2D

@export var animacion : AnimatedSprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.color_actual == 0:
		animacion.play("luzRoja")
	elif Global.color_actual == 1:
		animacion.play("luzVerde")
	else:
		animacion.play("luzAzul")
