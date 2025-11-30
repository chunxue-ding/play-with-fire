extends CharacterBody2D

class_name Enemy
@onready var die_sfx_player: AudioStreamPlayer2D = $DieSfxPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var hit_box: Area2D = $HitBox
@onready var shadow: ColorRect = $Sprite2D/Shadow

@export var power_up_longer_fire_scene: PackedScene
@export var power_up_big_fire_scene:PackedScene

var died:bool = false

func _physics_process(delta: float) -> void:
	if died : return;
	var direction_to_player: Vector2 = position.direction_to(Player.default.position)
	velocity = direction_to_player * 100

	move_and_slide()

func _on_hit_box_body_entered(body: Node2D) -> void: 
	if body.is_in_group("Player"):# Replace with function body.
		var player = body as Player
		player.kill(false)

func kill():
	died = true
	Global.score += 1 
	Events.on_score_changed.emit()
	die_sfx_player.play()
	
	Game.default.camera_2d.shake_frames = 10
	
	sprite_2d.scale.y = 1 
	var material_instance = sprite_2d.material.duplicate() as ShaderMaterial
	sprite_2d.material = material_instance
	
	create_tween().tween_method(func(v):
			material_instance.set_shader_parameter("dissolve_value",v)
	,1.0,0,0.75)
	
	create_tween().tween_property(shadow,"modulate",Color(0,0,0,0),0.75)
	
	collision_shape_2d.queue_free()
	hit_box.queue_free()
	
	if (Global.score > Global.best_score):
		Global.best_score = Global.score
		Events.on_best_score_changed.emit()
		
	get_tree().create_timer(0.75).timeout.connect(func():
		self.queue_free()	
	)
	
	var random_index = randi_range(1,10)
	
	if random_index == 1:
		var power_up_longer_fire = power_up_longer_fire_scene.instantiate() as Node2D
		power_up_longer_fire.global_position = self.position
		power_up_longer_fire.show()
		Game.default.call_deferred("add_child",power_up_longer_fire)
	elif random_index == 2 and not Global.big_fire:
		var power_up_big_fire = power_up_big_fire_scene.instantiate() as Node2D
		power_up_big_fire.global_position = self.position
		power_up_big_fire.show()
		Game.default.call_deferred("add_child",power_up_big_fire)
