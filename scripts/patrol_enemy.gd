extends Node2D

@export var distance := 64.0
@export var speed := 40.0
@export var vertical := false
@export var bob := 0.0
@export var art_faces_left := true

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var _start: Vector2
var _offset := 0.0
var _dir := 1.0
var _time := 0.0

var _dead := false

func _ready() -> void:
	_start = position
	_time = randf() * TAU

func _process(delta: float) -> void:
	if _dead:
		return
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
		
func die() -> void:
	if _dead:
		return
	_dead = true
	$Killzone.set_deferred("monitoring", false)
	$HurtBox.set_deferred("monitorable", false)
	GameState.play_sfx("hurt")
	var tween := create_tween()
	tween.tween_property(self, "modulate", Color(1, 0.3, 0.3, 0), 0.3)
	tween.tween_callback(queue_free)
