class_name MainGame
extends Node2D

var game_started = false
var blue_laps = 0
var red_laps = 0
@export var total_laps = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if blue_laps >= total_laps:
		$GameOverScreen/Title.text = "Blue Wins!"
		game_over()
	elif red_laps >= total_laps:
		$GameOverScreen/Title.text = "Red Wins!"
		game_over()


func game_over():
	$GameOverScreen.show()
	game_started = false


func _on_button_pressed() -> void:
	get_tree().reload_current_scene()


func _on_button_play_pressed() -> void:
	game_started = true
	$StartScreen.hide()
	
	
