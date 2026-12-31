extends Node2D

var oil = preload("res://game_components/raceCarGame/oil.tscn")
var oilSpawns: Array[Node] = []

func _ready() -> void:
	oilSpawns = get_tree().get_nodes_in_group("oilSpawns")

func _on_timer_oil_spill_timeout() -> void:
	if $"..".game_started == false:
		return
	
	var oilSpawnPoint = oilSpawns.pick_random()
	var new_oil:Oil = oil.instantiate()
	add_child(new_oil)
	new_oil.global_position = oilSpawnPoint.global_position
