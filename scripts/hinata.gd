extends Node2D

@export var DISTANCE := 24.0   
@export var SPEED= 14.0    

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
	end_text.modulate.a=0

func _process(delta):
	pass
	
func moveHinata(delta):
	position.x += direction * speed * delta
	if position.x >= startPosition + distance:
		direction = -1
	elif position.x <= startPosition:
		direction = 1
		
	sprite.flip_h = direction < 0
	
