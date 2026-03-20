##############
# ui.gd
##############

extends CanvasLayer

@onready var score = 0
@onready var flash = 1
@onready var font: Font = preload("res://assets/Xirod.otf")
@onready var score_label: Label = $Label
@onready var message_label: Label = $MessageLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score_label.add_theme_font_size_override("font_size", 100)
	score_label.add_theme_font_override("font", font)
	message_label.add_theme_font_size_override("font_size", 100)
	message_label.add_theme_font_override("font", font)
	message_label.add_theme_color_override("font_color", Color(1, 0.2, 0.2))

func add_score() -> void:
	score += 1
	flash = 1
	
func game_over() -> void:
	message_label.text = "Game Over"
	message_label.visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	score_label.text = str(score)
	score_label.add_theme_color_override("font_color", Color(flash, 0, 1 - flash))
	flash = max(0, flash - delta * 3)
