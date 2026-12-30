extends Node2D

var game_started = false
var blue_laps = 0
var red_laps = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_over():
	$GameOverScreen.show()
	game_started = false
