extends Button
@onready var audio_manager: AudioManager = $"../AudioManager"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(jugar, 4)


func jugar():
	Global.nivel_actual = 1
	Global.goto_scene("res://escenas/escena_principal.tscn")


func _play_hud_navegar():
	var hN = audio_manager.game_audio.hudNavegar
	audio_manager._play_sound(hN)

func _play_hud_jugar():
	var hJ = audio_manager.game_audio.hudJugar
	audio_manager._play_sound(hJ)
	await get_tree().create_timer(1).timeout
