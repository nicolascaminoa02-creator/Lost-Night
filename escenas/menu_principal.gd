extends Control
@onready var audio_manager: AudioManager = $AudioManager


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var mP = audio_manager.game_audio.musicaMenu
	audio_manager._play_music(mP)
