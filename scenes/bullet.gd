##############
# bullet.gd
##############

extends Area2D

@export var velocity = Vector2(0, 0)
@export var sprite_path = ""
@export var objType = ""

@onready var sprite = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if sprite_path != "":
		sprite.texture = load(sprite_path)	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += velocity * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
