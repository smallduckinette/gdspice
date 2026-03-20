##############
# shark.gd
##############

extends Area2D

@export var objType = "Monster"

@onready var x = randf_range(50, 1000)
@onready var amplitude = randf_range(20, 200)
@onready var speed = randf_range(20, 300)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x = x + amplitude * cos(Time.get_unix_time_from_system() * 5)
	position.y += speed * delta
	position += Vector2(0, 250) * delta
	if position.y + 50 > get_viewport_rect().size.y:
		queue_free()
		
func _on_area_entered(area: Area2D) -> void:
	if "objType" in area and area.objType == "Bullet":
		get_parent().score()
		queue_free()
