
extends Node2D

@export var DISTANCE := 24.0
@export var SPEED := 14.0

@onready var hinatapxl: Sprite2D = $Hinatapxl
@onready var found_area: Area2D = $FoundArea
@onready var found_text: Label = $FoundText
@onready var color_rect: ColorRect = $FadeLayer/ColorRect
@onready var end_text: Label = $FadeLayer/EndText

var startPosition := 0.0
var direction := 1
var found := false


func _ready() -> void:
	startPosition = position.x

	found_text.hide()
	color_rect.modulate.a = 0
	end_text.modulate.a = 0

	found_area.body_entered.connect(foundhinata)


func _process(delta: float) -> void:
	if not found:
		moveHinata(delta)


func moveHinata(delta: float) -> void:
	position.x += direction * SPEED * delta

	if position.x >= startPosition + DISTANCE:
		direction = -1
	elif position.x <= startPosition:
		direction = 1

	hinatapxl.flip_h = direction < 0


func foundhinata(body: Node2D) -> void:
	if found or not body.is_in_group("player"):
		return

	found = true
	GameState.finish()

	hinatapxl.flip_h = body.global_position.x < global_position.x

	await reunion(body)


func reunion(body: Node2D) -> void:
	var shout = textshow("Hinata!!")
	body.add_child(shout)
	shout.position = Vector2(-40, -58)

	await textanimation(shout)
	await get_tree().create_timer(0.9).timeout

	found_text.show()
	await textanimation(found_text)

	await get_tree().create_timer(1.4).timeout
	await theend()


func textshow(message: String) -> Label:
	var label = Label.new()
	var settings = LabelSettings.new()

	settings.font_size = 8
	settings.outline_size = 3
	settings.outline_color = Color.BLACK

	label.label_settings = settings
	label.text = message
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.size = Vector2(80, 12)
	label.z_index = 10

	return label


func textanimation(label: Label) -> void:
	label.pivot_offset = label.size / 2
	label.scale = Vector2.ZERO

	var tween = create_tween()
	tween.tween_property(label, "scale", Vector2.ONE, 0.3)

	await tween.finished


func theend() -> void:
	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, 1.5)

	await tween.finished

	var end_tween = create_tween()
	end_tween.tween_property(end_text, "modulate:a", 1.0, 0.8)

	await end_tween.finished
	await get_tree().create_timer(2.5).timeout
	get_tree().change_scene_to_file("res://scenes/Finish.tscn")
