extends CanvasLayer

class_name  GameUI
@onready var score_label: Label = $ScorePanel/ScoreLabel
@onready var best_score_label: Label = $ScorePanel/BestScoreLabel
@onready var game_over: UIGameOver = $GameOver

static var default:GameUI = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	default = self
	Events.on_score_changed.connect(func():
		update_score()
	)
	Events.on_best_score_changed.connect(func():
		update_best_score()
	)
	update_score()
	update_best_score()
	
func _exit_tree() -> void:
	default = null
		
func update_score():
	score_label.text = "Score:%d" % Global.score	


func update_best_score():
	best_score_label.text = "Score:%d" % Global.best_score	
