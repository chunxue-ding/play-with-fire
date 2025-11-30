extends Node2D


var current_seconds:float = 0 

@export
var enemy_scene:PackedScene

var enemy_gen_points:Array[Marker2D] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var children = get_children()
	for clild in children:
		var marker_2d = clild as Marker2D
		enemy_gen_points.append(marker_2d)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	current_seconds += delta
	
	if current_seconds >= 0.6:
		current_seconds -= 0.6
		var enemy = enemy_scene.instantiate() as Enemy
		var maker_2d = enemy_gen_points.pick_random()
		enemy.global_position = maker_2d.global_position
		enemy.show()
		get_parent().add_child(enemy)
		print("create enemy")
	pass
