extends TextureRect

@export var game_name: String
@export var game_number: String

var starting_ui = preload("res://scenes/starting_ui.tscn")
var race_car_game = preload("res://scenes/raceCarGame.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$LabelTitle.text = game_name
	$LabelNumber.text = "#" + game_number

func _on_button_pressed() -> void:
	print("button pressed")
	var picked_game
	if game_name == "starting_ui":
		picked_game = starting_ui.instantiate()
	if game_name == "Race Cars":
		picked_game = race_car_game.instantiate()
	$"../../../../../..".add_child(picked_game)
	picked_game.global_position = Vector2(0,0)
	$"../../../..".hide()
	
