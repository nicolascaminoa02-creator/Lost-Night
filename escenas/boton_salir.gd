extends Button
@onready var audio_manager: AudioManager = $"../../AudioManager"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_salir)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _salir():
	get_tree().quit()

func _play_hud_navegar():
	var hN = audio_manager.game_audio.hudNavegar
	audio_manager._play_sound(hN)

func _play_hud_salir():
	var hA= audio_manager.game_audio.hudAtras
	audio_manager._play_sound(hA)
	await get_tree().create_timer(1).timeout
