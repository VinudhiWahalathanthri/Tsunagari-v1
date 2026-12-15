extends Area2D

var _collected := false

func _ready() -> void:
	add_to_group("coins")

func _on_body_entered(_body: Node2D) -> void:
	if _collected:
		return
	_collected = true
	GameState.add_coin()
	queue_free()
