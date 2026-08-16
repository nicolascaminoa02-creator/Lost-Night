extends Node2D
@onready var audio_manager: AudioManager = $AudioManager

func _ready():
	var mF = audio_manager.game_audio.musicaFinal
	audio_manager._play_music(mF)
