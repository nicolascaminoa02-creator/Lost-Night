extends Button

@export var controlador_partida: ControladorPartida 
@export var boton_cargar: Button
@onready var audio_manager: AudioManager = $"../AudioManager"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_guardar)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _guardar():
	var cL = audio_manager.game_audio.click
	audio_manager._play_sound(cL)
		
	await get_tree().create_timer(0.5).timeout
		
	var gP = audio_manager.game_audio.partidaGuardada
	audio_manager._play_sound(gP)
	
	await get_tree().create_timer(1).timeout
	
	controlador_partida.guardar_partida()
	boton_cargar._cargar()
	
