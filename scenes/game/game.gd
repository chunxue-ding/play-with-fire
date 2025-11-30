extends Node2D

class_name Game

static var default:Game = null
@onready var camera_2d: CameraController = $Camera2D
@onready var music_player: AudioStreamPlayer2D = $MusicPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	default = self
	Global.reset_date()
	music_player.finished.connect(func():
		music_player.play()
	)
	
func _enit_tree() -> void:
	default = null
