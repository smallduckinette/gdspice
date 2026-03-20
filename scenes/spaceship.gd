extends CharacterBody2D

@onready var is_shooting = false
@onready var last_shoot_time = Time.get_unix_time_from_system()
@onready var bullet_scene = preload("res://scenes/bullet.tscn")

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const SHOOTING_RATE = 0.5

func _physics_process(delta: float) -> void:
	if is_shooting and Time.get_unix_time_from_system() > last_shoot_time + SHOOTING_RATE:
		_fire_bullet()
		last_shoot_time = Time.get_unix_time_from_system()

	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * SPEED
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event.is_action("ui_accept"):
		is_shooting = event.is_pressed();
		
func _fire_bullet() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.global_position = global_position + Vector2(0, -20)
	bullet.velocity = Vector2(0, -200)
	get_parent().add_child(bullet)
