class_name AudioManager
extends Node

@onready var audio_stream: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var music_player: AudioStreamPlayer2D = $MusicStreamPlayer2D
@onready var charla_stream: AudioStreamPlayer2D = $CharlaStreamPlayer2D


@export var game_audio : GameAudio


func _play_sound(setting: AudioSetting)-> void:
	audio_stream.stream = setting.source
	audio_stream.volume_db = setting.volume_db
	#audio_stream.pitch_scale = get_random_pitch(setting.pitch_randomness)
	audio_stream.play()

func _play_music(setting: AudioSetting) -> void:
	music_player.stream = setting.source
	music_player.play()

func _play_charla(setting: AudioSetting) -> void:
	charla_stream.stream = setting.source
	charla_stream.play()
