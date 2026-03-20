##############
# spaceship.gd
##############

extends Area2D

@onready var is_shooting = false
@onready var last_shoot_time = Time.get_unix_time_from_system()
@onready var bullet_scene = preload("res://scenes/bullet.tscn")
@onready var shooting_rate = 0.5
@onready var velocity = Vector2(0, 0)
@onready var guncount = 1 
@onready var speed = 300

func _process(delta: float) -> void:
	if is_shooting and Time.get_unix_time_from_system() > last_shoot_time + shooting_rate:
		_fire_bullet()
		last_shoot_time = Time.get_unix_time_from_system()

	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * speed
	position += velocity * delta

func _input(event: InputEvent) -> void:
	if event.is_action("ui_accept"):
		is_shooting = event.is_pressed();
		
func _fire_bullet() -> void:
	for i in range(1, guncount + 1, 1):
		var angle = i * 2 * PI / guncount + PI
		var bullet = bullet_scene.instantiate()
		bullet.global_position = global_position + Vector2(0, -20)
		bullet.velocity = 200 * Vector2(sin(angle), cos(angle))
		bullet.objType = "Bullet"
		get_parent().add_child(bullet) 


func _on_area_entered(area: Area2D) -> void :
	if "objType" in area and area.objType == "Present":
		area.queue_free()
		shooting_rate * 0.9
		velocity * 1.1
		guncount += 1
	if "objType" in area and (area.objType == "Fireball" or area.objType == "Monster"):
		get_parent().gameover()
		queue_free()
