##############
# game.gd
##############

extends Node2D

@onready var present_scene = preload("res://scenes/present.tscn")
@onready var shark_scene = preload("res://scenes/shark.tscn")
@onready var octopus_scene = preload("res://scenes/octopus.tscn")
@onready var ui = $Ui

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
 
func score() -> void:
	ui.add_score()
	
func gameover() -> void:
	ui.game_over()

func _on_timer_timeout() -> void:
	# Presents
	var x = randf_range(50, 1000)
	var present = present_scene.instantiate()
	present.position = Vector2(x, -20)
	add_child(present)
	# Sharks
	var shark = shark_scene.instantiate()
	add_child(shark)
	# Octopuses
	var octopus = octopus_scene.instantiate()
	add_child(octopus)
