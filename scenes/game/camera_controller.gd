extends Camera2D

class_name CameraController

var origin_pos:Vector2;

var shake_frames:int = 0 
var shake_a:float = 8

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	origin_pos = self.position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if shake_frames > 0:
		var random_shake_x = randf_range(-shake_a,shake_a)
		var random_shake_y = randf_range(-shake_a,shake_a)
		self.position = Vector2(random_shake_x,random_shake_y) + origin_pos
		shake_frames -= 1
	else:
		self.position = origin_pos
