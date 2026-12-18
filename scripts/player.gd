extends CharacterBody2D

const SPEED = 160.0
const JUMP_VELOCITY = -300.0
const CLIMB_SPEED = 80.0

const ACCELERATION = 500.0
const FRICTION = 600.0

var is_attacking := false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack: Area2D = $Attack


var _ladders: Array[Area2D] = []
var _climbing := false
var _feet_offset := 13.0

func _ready() -> void:
	add_to_group("player")
	var collision := $CollisionShape2D as CollisionShape2D
	if collision.shape is CircleShape2D:
		_feet_offset = collision.position.y + (collision.shape as CircleShape2D).radius

func enter_ladder(ladder: Area2D) -> void:
	if not _ladders.has(ladder):
		_ladders.append(ladder)

func exit_ladder(ladder: Area2D) -> void:
	_ladders.erase(ladder)
	if _ladders.is_empty():
		_climbing = false

func _physics_process(delta: float) -> void:
	if GameState.dead:
		_play("death")
		velocity.x = 0
		velocity += get_gravity() * delta
		move_and_slide()
		return
	if GameState.finished:
		_play("idle")
		velocity = Vector2.ZERO
		return

	# Movement input
	var direction := Input.get_axis("move_left", "move_right")
	var climb_input := Input.get_axis("move_up", "move_down")

	# Grab a ladder
	if not _climbing and not _ladders.is_empty() and climb_input != 0:
		_climbing = true
	if _climbing:
		_climb(direction, climb_input)
		return
		
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		GameState.play_sfx("jump")
	
	# Attackk
	if Input.is_action_just_pressed("kill") and is_on_floor() and not is_attacking:
		print("Attacking")
		_attack()
		
	_face(direction)

	if is_attacking:
		pass
	elif is_on_floor():
		if direction == 0:
			_play("idle")
		else:
			_play("run")
	else:
		_play("jump")
		
	#horiscontal movement
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
	move_and_slide()

func _attack() -> void:
	is_attacking = true
	_play("attack")
	print("Attacking now")
	GameState.play_sfx("jump")
	await get_tree().create_timer(0.15).timeout
	for area in attack.get_overlapping_areas():
		var enemy := area.get_parent()
		if enemy.has_method("die"):
			enemy.die()
	await animated_sprite_2d.animation_finished
	is_attacking = false


func _climb(direction: float, climb_input: float) -> void:
	velocity.x = direction * SPEED * 0.6
	velocity.y = climb_input * CLIMB_SPEED

	var top := INF
	for ladder in _ladders:
		top = minf(top, ladder.global_position.y)
	var feet := global_position.y + _feet_offset
	if climb_input < 0 and feet <= top - 2.0:
		velocity.y = 0

	if Input.is_action_just_pressed("jump"):
		_climbing = false
		velocity.y = JUMP_VELOCITY * 0.8
		GameState.play_sfx("jump")

	_face(direction)
	_play("climb")
	animated_sprite_2d.speed_scale = 1.0 if velocity.length() > 1.0 else 0.0

	move_and_slide()
	if climb_input > 0 and is_on_floor():
		_climbing = false

func _face(direction: float) -> void:
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true
		attack.position.x = -16.0 if animated_sprite_2d.flip_h else 16.0

func _play(animation: StringName) -> void:
	if animation != "climb":
		animated_sprite_2d.speed_scale = 1.0
	if animated_sprite_2d.sprite_frames.has_animation(animation):
		animated_sprite_2d.play(animation)
		
	
