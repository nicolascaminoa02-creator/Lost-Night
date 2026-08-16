extends Node2D
##@onready var sfx_click: AudioStreamPlayer2D = $sfx_click

@export var niveles : Array[PackedScene]

var _nivel_instanciado : Node

var _zoom_actual : Node
var zoom_abierto : bool = false

var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_izquierda = preload("res://imagenes/mouse_izquierda.png")
var mouse_derecha = preload("res://imagenes/mouse_derecha.png")

#que arranque ya con el mouse default 
func _ready() -> void:
	Global.nivel_actual = 1 
	Input.set_custom_mouse_cursor(mouse_default)
	print("el nivel actual es:", Global.nivel_actual)
	_crear_nivel(Global.nivel_actual)


func _crear_nivel(numero_nivel : int):
	_nivel_instanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_instanciado)
	print(Global.escena_actual)
	Global.nivel_actual = numero_nivel
	
	conectar_zoomables()
	
	for nodo in _nivel_instanciado.get_tree().get_nodes_in_group("zoomables"):
		if nodo.has_signal("abrir_zoom"):
			nodo.abrir_zoom.connect(_abrir_zoom)
			if not nodo.abrir_zoom.is_connected(_abrir_zoom):
				nodo.abrir_zoom.connect(_abrir_zoom)
	
	await get_tree().create_timer(0.5).timeout
	
func _eliminar_nivel():
	if is_instance_valid(_nivel_instanciado):
		_nivel_instanciado.queue_free()
	_nivel_instanciado = null
	
func _reiniciar_nivel():
	_eliminar_nivel()
	_crear_nivel.call_deferred(Global.nivel_actual)
	
func siguiente_nivel():
	##sfx_click.play()
	if zoom_abierto:
		return

	Global.nivel_actual +=1 

	if Global.nivel_actual == 4:
		Global.nivel_actual = 0 
	if Global.nivel_actual == 5:
		Global.nivel_actual = 1 
	_eliminar_nivel()
	_crear_nivel.call_deferred(Global.nivel_actual)
	


func anterior_nivel():
	##sfx_click.play()
	if zoom_abierto:
		return
	Global.nivel_actual -=1
	if Global.nivel_actual == 0:
		Global.nivel_actual = 4
	if Global.nivel_actual == -3:
		Global.nivel_actual = 1
	_eliminar_nivel()
	_crear_nivel.call_deferred(Global.nivel_actual)

func conectar_zoomables():
	var objetos_zoom = _nivel_instanciado.get_tree().get_nodes_in_group("zoomables")
	for objeto in objetos_zoom:
		if objeto.has_signal("abrir_zoom"):
			if not objeto.abrir_zoom.is_connected(_abrir_zoom):
				objeto.abrir_zoom.connect(_abrir_zoom)


func _abrir_zoom(ruta:String):
	##sfx_click.play()
	zoom_abierto = true
	$AreaDerecha.monitoring = false
	$AreaIzquierda.monitoring = false
	_nivel_instanciado.visible = false
	_nivel_instanciado.process_mode = Node.PROCESS_MODE_DISABLED
	_zoom_actual = load(ruta).instantiate()
	add_child(_zoom_actual)
	_zoom_actual.cerrar_zoom.connect(_cerrar_zoom)

func _cerrar_zoom():
	##sfx_click.play()
	$AreaDerecha.monitoring = true
	$AreaIzquierda.monitoring = true
	if is_instance_valid(_zoom_actual):
		_zoom_actual.queue_free()
	
	_nivel_instanciado.visible = true
	_nivel_instanciado.process_mode = Node.PROCESS_MODE_INHERIT
	
	zoom_abierto = false
	_zoom_actual = null

# cambiar el mouse según la posición
func change_cursor_hand_left():
	if zoom_abierto:
		return
	Input.set_custom_mouse_cursor(mouse_izquierda)
	

func change_cursor_hand_right():
	if zoom_abierto:
		return
	Input.set_custom_mouse_cursor(mouse_derecha)
	
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(mouse_default)


func _on_area_derecha_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		await get_tree().create_timer(0.5).timeout
		print("dale loco siguiente")
		siguiente_nivel()
		

func _on_area_izquierda_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton  and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		await get_tree().create_timer(0.5).timeout
		print("dale loco anterior")
		anterior_nivel()
