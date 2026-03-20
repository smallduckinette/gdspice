##############
# octopus.gd
##############

extends Area2D

@export var objType = "Monster"

@onready var bullet_scene = preload("res://scenes/bullet.tscn")
@onready var speed = randf_range(50, 300)
@onready var angle = randf_range(0, 2 * PI)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(randf_range(50, 1000), -20)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += Vector2(0, speed) * delta
	if position.y + 50 > get_viewport_rect().size.y:
		queue_free()

func _on_timer_timeout() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.global_position = global_position
	bullet.velocity = Vector2(200 * sin(angle), 200 * cos(angle))
	bullet.sprite_path = "res://assets/fireball.png"
	bullet.objType = "Fireball"
	get_parent().add_child(bullet)
	angle += PI / 8


func _on_area_entered(area: Area2D) -> void:
	if "objType" in area and area.objType == "Bullet":
		get_parent().score()
		queue_free()
