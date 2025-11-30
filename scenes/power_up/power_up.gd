extends Area2D

class_name PowerUp
@onready var sprite_anchor: Node2D = $SpriteAnchor
@onready var shadow: ColorRect = $Shadow
@onready var sprite_2d: Sprite2D = $SpriteAnchor/Sprite2D

var process_area:bool = false
var fly_to_player:bool = false

func play_appear_animation():
	var up_pos = sprite_anchor.position + Vector2.UP * 16 * 5;
	var origin_pos = sprite_anchor.position
	var tween_up_down = create_tween()
	tween_up_down.tween_property(sprite_anchor,"position",up_pos,0.4).set_ease(Tween.EASE_OUT)
	tween_up_down.tween_interval(0.1)
	tween_up_down.tween_property(sprite_anchor,"position",origin_pos,0.3).set_ease(Tween.EASE_IN)

	var op:int = randi_range(1,2) == 1 and 1 or -1 
	var to_angle = 360 * 2 * op
	var tween_rotate = create_tween()
	tween_rotate.tween_property(sprite_anchor,"rotation_degrees",to_angle,0.8)
	tween_rotate.finished.connect(func():
		process_area = true
	)
	
func execute():
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.body_entered.connect(func(body:Node2D):
		if body.is_in_group("Player"):
			fly_to_player = true
	)
	play_appear_animation()

var current_seconds:float = 0 
var frames:int = 0 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if fly_to_player and process_area:
		shadow.hide()
		var player_pos = Player.default.global_position
		var sprite_pos = sprite_anchor.global_position
		var distance_to_player = sprite_pos.distance_to(player_pos)
		if distance_to_player < 8:
			execute()
			queue_free()
		else:
			sprite_anchor.global_position = lerp(sprite_pos,player_pos,0.1)
	
	if not process_area:return
	if fly_to_player:return
	
	frames += 1 
	
	if 5 - current_seconds < 2:
		sprite_2d.modulate = Color(1,1,1,frames % 2)
	
	current_seconds += delta
	if current_seconds >= 5:
		queue_free()
