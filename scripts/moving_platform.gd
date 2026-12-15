extends AnimatableBody2D
## A floating platform that glides back and forth.
## travel = how far it moves from where you placed it; duration = seconds for one full trip.

@export var travel := Vector2(96, 0)
@export var duration := 3.0
## Shifts the timing so neighbouring platforms don't move in sync (0 to 1).
@export_range(0.0, 1.0) var phase := 0.0

var _start: Vector2
var _time := 0.0


func _ready() -> void:
	_start = position
	_time = phase * duration


func _physics_process(delta: float) -> void:
	_time += delta
	var k := 0.5 - 0.5 * cos(_time / duration * TAU)
	position = _start + travel * k
