extends Node2D
## Walks (or flies) back and forth between where it was placed and start + distance.
## Touching its Killzone child kills the player.

@export var distance := 64.0
@export var speed := 40.0
## Move up and down instead of left and right.
@export var vertical := false
## Extra up-and-down wobble in pixels (good for flying enemies).
@export var bob := 0.0
## Set this if the sprite art faces left.
@export var art_faces_left := true

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var _start: Vector2
var _offset := 0.0
var _dir := 1.0
var _time := 0.0


func _ready() -> void:
	_start = position
	_time = randf() * TAU


func _process(delta: float) -> void:
	_time += delta
	_offset += _dir * speed * delta
	if _offset >= distance:
		_offset = distance
		_dir = -1.0
	elif _offset <= 0.0:
		_offset = 0.0
		_dir = 1.0
	var axis := Vector2.DOWN if vertical else Vector2.RIGHT
	position = _start + axis * _offset + Vector2(0, sin(_time * 4.0) * bob)
	if not vertical:
		sprite.flip_h = (_dir > 0.0) == art_faces_left
