extends Node2D

signal cerrar_zoom
@onready var remoto_grande: Sprite2D = $RemotoGrande
@onready var audio_manager: AudioManager = $AudioManager
@onready var color_rect: ColorRect = $ColorRect


@onready var celu: Sprite2D = $Celu
@export var celu_item : ItemData

@onready var control_remoto: Sprite2D = $ControlRemoto
@export var control_remoto_item : ItemData

const DIALOGO_TELE = preload("res://dialogues/Tele.dialogue")
const EL_CELU = preload("res://dialogues/el_celu.dialogue")

var mouse_default = preload("res://imagenes/mouse_default.png")
var mouse_abajo = preload("res://imagenes/mouse_abajo.png")
var mouse_detalle = preload("res://imagenes/mouse_ojo.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var transicion = create_tween()
	transicion.tween_property($ColorRect, "modulate:a", 0.0, 0.5)				
	await get_tree().create_timer(1).timeout
	$ColorRect.visible = false
	if Global.celular_agarrado == true:
		$Celu.queue_free()
	
	if Global.controlRemoto_agarrado == true:
		$ControlRemoto.queue_free()
		
	Input.set_custom_mouse_cursor(mouse_default)
	await get_tree().create_timer(0.5).timeout
	DialogueManager.show_dialogue_balloon(DIALOGO_TELE)

func change_cursor_hand_abajo():
	Input.set_custom_mouse_cursor(mouse_abajo)

func change_cursor_hand_detalle():
	Input.set_custom_mouse_cursor(mouse_detalle)
	var pO = audio_manager.game_audio.pistaObjeto
	audio_manager._play_sound(pO)
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(mouse_default)

func _process(delta: float) -> void:
	if Global.telePrendida == false:
		$Tele.texture = load("res://imagenes/tele mesa oscura.png")
		$TeleInterior.texture = load("res://imagenes/tele_apagada.png")
		
		
		
			
	elif Global.telePrendida == true:
		
		$Tele.texture = load("res://imagenes/tele mesa iluminada.png")
		if Global.teleCanal == 1:
			$TeleInterior.texture = load("res://imagenes/tele prendida 2.png")
		elif Global.teleCanal == 2:
			$TeleInterior.texture = load("res://imagenes/tele prendida1.png")
		elif Global.teleCanal == 3:
			$TeleInterior.texture = load("res://imagenes/tele rendida (1).png")
		elif Global.teleCanal == 4:
			$TeleInterior.texture = load("res://imagenes/tele rendida (2).png")
	
	if $TeleInterior.texture == load("res://imagenes/tele prendida1.png"):
		var sG = audio_manager.game_audio.screamer
		audio_manager._play_sound(sG)
	
	
	if Global.controlRemoto_agarrado == true:
		$RemotoGrande.visible = true
		
	else:
		$RemotoGrande.visible = false
	print(Global.teleCanal)
	
func prender_apagar(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.telePrendida == true:
			Global.telePrendida = false
			var cL = audio_manager.game_audio.click
			audio_manager._play_sound(cL)
		
		elif Global.telePrendida == false:
			Global.telePrendida = true
			var cL = audio_manager.game_audio.click
			audio_manager._play_sound(cL)


func canal_arriba(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Global.teleCanal += 1
		if Global.teleCanal > 4:
			Global.teleCanal = 1
		
func canal_abajo(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Global.teleCanal -= 1
		if Global.teleCanal == 0:
			Global.teleCanal = 4

		



func _on_area_2d_input_event(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		await get_tree().create_timer(0.5).timeout
		cerrar_zoom.emit()
		Global.nivel_actual = 2
		queue_free()

func agarrar_celular(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.celular_agarrado == false && Global.telePrendida == true:
			if Global.add_item(celu_item):
				Global.celular_agarrado = true
				var tween1 = create_tween()
				tween1.tween_property($Celu, "modulate:a", 1.0, 0.4)
				tween1.tween_property($Celu, "scale", Vector2(0.16, 0.16), 0.5)
				tween1.tween_property($Celu, "modulate:a", 0.0, 1.0)
				
				await get_tree().create_timer(2).timeout
				
				cerrar_zoom.emit()
		elif Global.celular_agarrado == false && Global.telePrendida == false:
			await get_tree().create_timer(0.5).timeout
			DialogueManager.show_dialogue_balloon(EL_CELU)

func agarrar_control_remoto(viewport, event, shape_idx) :
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Global.controlRemoto_agarrado == false :
			
			
			var tween1 = create_tween()
			tween1.tween_property($ControlRemoto, "modulate:a", 1.0, 0.4)
			tween1.tween_property($ControlRemoto, "scale", Vector2(0.14, 0.14), 0.5)
			tween1.tween_property($ControlRemoto, "modulate:a", 0.0, 1.0)
			Global.controlRemoto_agarrado = true
			await get_tree().create_timer(4).timeout
			$ControlRemoto.queue_free()
			
		
