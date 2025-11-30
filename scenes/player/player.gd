extends CharacterBody2D
class_name Player
static var default:Player = null
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var die_sfx_player: AudioStreamPlayer2D = $DieSfxPlayer
@onready var shadow: Sprite2D = $Sprite2D/Shadow
@onready var power_up_sfx_player: AudioStreamPlayer2D = $PowerUpSfxPlayer
@onready var message: Label = $Message

@export var small_fire_scene:PackedScene
@export var big_fire_scene:PackedScene

var died:bool = false

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func display_message(msg_text:String):
	var msg = message.duplicate() as Label
	msg.text = msg_text
	msg.modulate = Color.WHITE
	msg.show()
	msg.global_position = message.global_position
	Game.default.add_child(msg)
	var tween = create_tween()
	var to_pos = msg.global_position + Vector2.UP * 32
	tween.tween_property(msg,"global_position",to_pos,2)
	tween.tween_property(msg,"modulate",Color(1,1,1,0),1)
	tween.finished.connect(func():
		msg.queue_free()
	)

func _ready() -> void:
	message.hide()
	default = self
	
func _exit_tree() -> void:
	default = null

var attack_duration:float = 0.2 
var current_duration:float = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if died:return;
	if not Global.game_running:return;
	
	current_duration += delta
	
	if current_duration >= attack_duration and Input.is_action_pressed("fire"):
		current_duration = 0
		current_duration -= attack_duration
		var mouse_pos = get_global_mouse_position()
		
		if Global.big_fire:
			var big_fire = big_fire_scene.instantiate() as Node2D
			big_fire.global_position = mouse_pos
			big_fire.show()
			Game.default.add_child(big_fire)
		else:
			var small_fire = small_fire_scene.instantiate() as Node2D
			small_fire.global_position = mouse_pos
			small_fire.show()
			Game.default.add_child(small_fire)
		
func _physics_process(delta: float) -> void:
	if died: return;
	if not Global.game_running:return;
	
	var direction : Vector2 = Input.get_vector("left","right","up","down")
	velocity = direction * SPEED
	move_and_slide()

func kill(by_fire = true):
	died = true
	Game.default.music_player.stop()
	sprite_2d.scale.y = 0.3
	collision_shape_2d.queue_free()
	die_sfx_player.play()
	
	if by_fire:
		var material_instance = sprite_2d.material.duplicate() as ShaderMaterial
		sprite_2d.material = material_instance
		
		create_tween().tween_method(func(v):
			material_instance.set_shader_parameter("dissolve_value",v)
		,1.0,0,0.75)
	
	create_tween().tween_property(shadow,"modulate",Color(0,0,0,0),0.75)
	
	get_tree().create_timer(0.75).timeout.connect(func():
		Global.game_over()
	)
