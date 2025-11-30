extends Node

var score:int = 0 
var best_score:int = 0
var game_running:bool = false

var file_burn_seconds:float = 1.0
var big_fire:bool = false

func _ready() -> void:
	reset_date()
	load_best_score()
	
	Events.on_best_score_changed.connect(func():
		save_best_score()
	)

func reset_date():
	score = 0
	file_burn_seconds = 1.0
	big_fire = false 
	Events.on_score_changed.emit()
	Global.game_running = true
	Engine.time_scale = 1 
	
func game_over():
	Global.game_running = false
	Engine.time_scale = 0
	GameUI.default.game_over.show()

func save_best_score():
	var file = ConfigFile.new()
	file.set_value("user_data","best_score",best_score)
	file.save("user://game_data.ini")
	
func load_best_score():
	var file =ConfigFile.new()
	var result = file.load("user://game_data.ini")
	if result == OK:
		best_score = file.get_value("user_data","best_score",0)
	else:
		best_score = 0

	
