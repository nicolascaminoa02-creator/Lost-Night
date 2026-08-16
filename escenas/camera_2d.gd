extends Camera2D

func _physics_process(delta: float) -> void:
	_cameraUpdate()

func _cameraUpdate():
		var pos = get_local_mouse_position()
		if pos.x >= -50 and pos.x < 50:
			set_position(pos)
