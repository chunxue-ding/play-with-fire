extends Area2D
@onready var remain_seconds: Label = $RemainSeconds

var damage:int = 2 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.body_entered.connect(func(body:Node2D):
		if body.is_in_group("Enemy"):
			var enemy = body as Enemy
			enemy.kill()
			damage -= 1 
		elif body.is_in_group("Player"):
			var player = body as Player
			player.kill()
			damage -= 1
		
		if damage <= 0 :
			self.queue_free()
	)
	
	burn_seconds = 1 
	
var current_seconds:float = 0 
var burn_seconds:float = 1 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if current_seconds >= Global.file_burn_seconds:
		current_seconds = Global.file_burn_seconds
		queue_free()
		return
		
	remain_seconds.text = "%0.1f" %(Global.file_burn_seconds-current_seconds)
	current_seconds += delta
