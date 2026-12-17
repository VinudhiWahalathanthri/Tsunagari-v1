extends Area2D

## Which scene to load after this level is finished.
@export_file("*.tscn") var next_scene := ""


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player") or GameState.finished:
		return
	GameState.finish()
	await get_tree().create_timer(1.5).timeout   # let the finish sound play
	if next_scene != "":
		get_tree().change_scene_to_file(next_scene)
