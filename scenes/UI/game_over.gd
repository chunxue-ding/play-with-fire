extends Panel

class_name  UIGameOver

@onready var current: Label = $Current
@onready var best: Label = $Best
@onready var btn_restart: Button = $BtnRestart

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	btn_restart.pressed.connect(func():
		get_tree().reload_current_scene()
	)
	Events.on_score_changed.connect(func():
		current.text = "Score:" + str(Global.score)
	)
	Events.on_best_score_changed.connect(func():
		best.text = "Best:" + str(Global.best_score)
	)
	best.text = "Best:" + str(Global.best_score)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
