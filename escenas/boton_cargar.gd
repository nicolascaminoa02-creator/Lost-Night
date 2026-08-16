extends Button

@export var controlador_partida: ControladorPartida 
@export var boton_jugar: Button
@onready var audio_manager: AudioManager = $"../../AudioManager"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_cargar)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _cargar():
	controlador_partida.cargar_partida()
	boton_jugar.jugar()
	
func _play_hud_navegar():
	var hN = audio_manager.game_audio.hudNavegar
	audio_manager._play_sound(hN)
