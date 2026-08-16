extends Node2D

@export var niveles : Array[PackedScene]
@onready var audio_manager: AudioManager = $AudioManager
@export var controlador_partida: ControladorPartida

var _nivel_instanciado : Node

var _zoom_actual : Node
var zoom_abierto : bool = false

var is_dialogue_active : bool = false

signal abrir_zoom(ruta:String)

const DIALOGO_INICIAL = preload("res://dialogues/MonologoInicial.dialogue")
const DIALOGO_INICIAL2 = preload("res://dialogues/MonologoInicial2.dialogue")
const INVENTARIO_EN_ZOOM = preload("uid://bua1p2pmatqan")




var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_izquierda = preload("res://imagenes/mouse_izquierda.png")
var mouse_derecha = preload("res://imagenes/mouse_derecha.png")

#que arranque ya con el mouse default 
func _ready() -> void:
	add_to_group("zoomables")
	Input.set_custom_mouse_cursor(mouse_default)
	print("el nivel actual es:", Global.nivel_actual)
	_crear_nivel(Global.nivel_actual)
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	var mF = audio_manager.game_audio.musicaLiving
	audio_manager._play_music(mF)
	
	var cF = audio_manager.game_audio.conversacionLoop
	audio_manager._play_charla(cF)
	
	if not is_dialogue_active:
		await get_tree().create_timer(2).timeout
		DialogueManager.show_dialogue_balloon(DIALOGO_INICIAL)
	
	

func _on_dialogue_started(dialogue):
	is_dialogue_active = true

func _on_dialogue_ended(dialogue):
	await get_tree().create_timer(0.2).timeout
	is_dialogue_active = false


func _crear_nivel(numero_nivel : int):
	_nivel_instanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_instanciado)
	print(Global.escena_actual)
	Global.nivel_actual = numero_nivel
	
	conectar_zoomables()
	
	for nodo in _nivel_instanciado.get_tree().get_nodes_in_group("zoomables"):
		if nodo.has_signal("abrir_zoom"):
			if not nodo.abrir_zoom.is_connected(_abrir_zoom):
				nodo.abrir_zoom.connect(_abrir_zoom)
				
	controlador_partida.guardar_partida()
	
	Global.tiempo_total()
	
	
func _eliminar_nivel():
	if is_instance_valid(_nivel_instanciado):
		_nivel_instanciado.queue_free()
	_nivel_instanciado = null
	
func _reiniciar_nivel():
	_eliminar_nivel()
	_crear_nivel.call_deferred(Global.nivel_actual)
	
func siguiente_nivel():
	var cL = audio_manager.game_audio.click
	audio_manager._play_sound(cL)
		
	await get_tree().create_timer(0.5).timeout
		
	var cE = audio_manager.game_audio.cambiarEscena
	audio_manager._play_sound(cE)
	
	if zoom_abierto:
		return

	Global.nivel_actual +=1 
	
	if Global.nivel_actual == 5:
		Global.nivel_actual = 0 
	if Global.nivel_actual == 6:
		Global.nivel_actual = 1 
	_eliminar_nivel()
	_crear_nivel.call_deferred(Global.nivel_actual)


func anterior_nivel():
	var cL = audio_manager.game_audio.click
	audio_manager._play_sound(cL)
		
	await get_tree().create_timer(0.5).timeout
		
	var cE = audio_manager.game_audio.cambiarEscena
	audio_manager._play_sound(cE)
	
	if zoom_abierto:
		return
	
	Global.nivel_actual -=1
	
	if Global.nivel_actual == 0:
		Global.nivel_actual = 5
	if Global.nivel_actual == -4:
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
	
	zoom_abierto = true
	$AreaDerecha.monitoring = false
	$AreaIzquierda.monitoring = false
	
	_nivel_instanciado.visible = false
	_nivel_instanciado.process_mode = Node.PROCESS_MODE_DISABLED
	_zoom_actual = load(ruta).instantiate()
	add_child(_zoom_actual)
	_zoom_actual.cerrar_zoom.connect(_cerrar_zoom)

func _cerrar_zoom():
	
	$AreaDerecha.monitoring = true
	$AreaIzquierda.monitoring = true
	if is_instance_valid(_zoom_actual):
		_zoom_actual.queue_free()
	
	_nivel_instanciado.visible = true
	_nivel_instanciado.process_mode = Node.PROCESS_MODE_INHERIT
	
	zoom_abierto = false
	_zoom_actual = null
	await get_tree().create_timer(0.5).timeout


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
		siguiente_nivel()
		

func _on_area_izquierda_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton  and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		
		await get_tree().create_timer(0.5).timeout
		anterior_nivel()
		
func _process(delta):
	if Input.is_action_just_pressed("ui_accept") && zoom_abierto == false:
		Global.mochilaAbierta = true
		
		var aI = audio_manager.game_audio.abrirInventario
		audio_manager._play_sound(aI)
		
		await get_tree().create_timer(0.5).timeout
		abrir_zoom.emit("res://escenas/inventario.tscn")
	if Input.is_action_just_pressed("ui_accept") && zoom_abierto == true:
		DialogueManager.show_dialogue_balloon(INVENTARIO_EN_ZOOM)
		
	if Global.inventory.size() == Global.MAX_SLOTS:
		Global.todosLosObjetos = true
		print("tengo todos los objetos")
		Global.nivel_final = 1
	else: 
		Global.todosLosObjetos = false
		Global.nivel_final = 2
	
