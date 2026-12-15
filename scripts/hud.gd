extends CanvasLayer

func _ready() -> void:
	layer = 10

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
