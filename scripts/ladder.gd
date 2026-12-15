@tool
extends Area2D
## A climbable ladder. Its origin is the TOP of the ladder; set the height in tiles.
## Place the top level with the ledge you want the player to climb onto.

@export_range(1, 40) var height_tiles: int = 4:
	set(value):
		height_tiles = value
		if is_node_ready():
			_apply_height()


func _ready() -> void:
	_apply_height()
	if Engine.is_editor_hint():
		return
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func top_y() -> float:
	return global_position.y


func _apply_height() -> void:
	var height := height_tiles * 16.0
	var sprite := $Sprite2D as Sprite2D
	sprite.region_rect = Rect2(0, 0, 16, height)
	if Engine.is_editor_hint():
		return
	var shape := RectangleShape2D.new()
	shape.size = Vector2(12, height)
	var collision := $CollisionShape2D as CollisionShape2D
	collision.shape = shape
	collision.position = Vector2(0, height / 2.0)


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("enter_ladder"):
		body.enter_ladder(self)


func _on_body_exited(body: Node2D) -> void:
	if body.has_method("exit_ladder"):
		body.exit_ladder(self)
