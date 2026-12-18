extends Node2D
## Level root: counts the coins, resets the run and starts the clock on the first move.

const START_ACTIONS := ["move_left", "move_right", "move_up", "move_down", "jump","kill"]


func _ready() -> void:
	Engine.time_scale = 1.0
	GameState.start_level(get_tree().get_nodes_in_group("coins").size())


func _process(_delta: float) -> void:
	if GameState.started:
		return
	for action in START_ACTIONS:
		if InputMap.has_action(action) and Input.is_action_pressed(action):
			GameState.begin_timer()
			return
