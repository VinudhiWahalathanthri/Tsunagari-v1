
extends Control

const NEXT_SCENE = "res://scenes/main_menu.tscn"

var dialogue = [
	{
		"name": "Narrator",
		"text": "After searching for hours, Kaito finally found Hinata.",
		"translation": "何時間も探し続けた後、カイトはついにヒナタを見つけました。",
		"bg": "res://sprites/Story/dark.jpg",
		"hinata": false,
		"kaito": false,
		"kaito_pose": "res://sprites/Story/kaito2.png",
		"hinata_pose": "res://sprites/Story/hinata2.png"
	},
	{
		"name": "Kaito",
		"text": "Hinata!! I'm so glad you're fine. What is this madness? Do you have any idea what you've caused?",
		"translation": "ヒナタ！無事で本当によかった。何を考えているんだ？自分が何を引き起こしたかわかっているのか？",
		"hinata": true,
		"kaito": true,
		"kaito_pose": "res://sprites/Story/kaito2.png",
		"hinata_pose": "res://sprites/Story/hinata2.png"
	},
	{
		"name": "Hinata",
		"text": "I don't want to go back, Kaito. I'm never free in the palace. I want to run away.",
		"translation": "戻りたくないの、カイト。お城では自由になれない。私は逃げ出したいの。"
	},
	{
		"name": "Hinata",
		"text": "How did you find me, Kaito?",
		"translation": "どうして私を見つけられたの、カイト？"
	},
	{
		"name": "Kaito",
		"text": "I know every step you take, Princess.",
		"translation": "姫様がどこへ行くのか、僕にはわかります。"
	},
	{
		"name": "Narrator",
		"text": "The two looked at each other in silence.",
		"translation": "二人は黙って見つめ合いました。",
		"kaito_pose": "res://sprites/Story/kaito.png",
		"hinata_pose": "res://sprites/Story/hinata.png"
	},
	{
		"name": "Kaito",
		"text": "Hinata, we've known each other for as long as I can remember. If you're running away, we're doing it together.",
		"translation": "ヒナタ、物心ついた頃からずっと一緒だった。逃げるなら、僕も一緒に行くよ。君がいないお城なんて、楽しくないからね。",
		"bg": "res://sprites/Story/sky.jpg",
		"fade":true,
		"reunion": true,
		"hinata": false,
		"kaito": false
	},
	{
		"name": "Kaito",
		"text": "It's not like the palace would be fun without you.",
		"translation": "ヒナタ、物心ついた頃からずっと一緒だった。逃げるなら、僕も一緒に行くよ。君がいないお城なんて、楽しくないからね。",
		"bg": "res://sprites/Story/sky.jpg",
		"fade":true,
		"reunion": true,
		"hinata": false,
		"kaito": false
	},
	{
		"name": "Kaito",
		"text": "Better Together Right?",
		"translation": "ヒナタ、物心ついた頃からずっと一緒だった。逃げるなら、僕も一緒に行くよ。君がいないお城なんて、楽しくないからね。",
		"bg": "res://sprites/Story/sky.jpg",
		"fade":true,
		"reunion": true,
		"hinata": false,
		"kaito": false
	}
]

@onready var background: TextureRect = $Background
@onready var hinata: TextureRect = $Hinata
@onready var kaito: TextureRect = $Kaito
@onready var reunion: TextureRect = $Reunion

@onready var name_label: Label = $DialogBox/VBoxContainer/Name
@onready var content: Label = $DialogBox/VBoxContainer/Content
@onready var color_rect: ColorRect = $ColorRect
@onready var translation: Label = $DialogBox/VBoxContainer/Translation

var current_line = 0
var typing
var busy = false

func _ready():
	color_rect.modulate.a = 0
	reunion.hide()
	show_dialogue()

func _unhandled_input(event):
	if event.is_action_pressed("ui_accept") or (event is InputEventMouseButton and event.pressed):
		next_line()

func next_line():
	if busy:
		return

	if content.visible_ratio < 1 or translation.visible_ratio < 1:
		typing.kill()
		content.visible_ratio = 1
		translation.visible_ratio = 1
		return

	current_line += 1

	if current_line >= dialogue.size():
		finsihstory()
		return

	show_dialogue()


func show_dialogue():
	var line = dialogue[current_line]
	var speaker = line["name"]
	var message = line["text"]
	var japanese = line["translation"]

	showbackgrounds(line)

	name_label.text = "" if speaker == "Narrator" else speaker
	content.text = message
	translation.text = japanese

	hinata.modulate = Color.WHITE if speaker == "Hinata" else Color(0.5, 0.5, 0.5)
	kaito.modulate = Color.WHITE if speaker == "Kaito" else Color(0.5, 0.5, 0.5)

	content.visible_ratio = 0
	translation.visible_ratio = 0

	typing = create_tween()
	typing.tween_property(content, "visible_ratio", 1, message.length() * 0.03)
	typing.parallel().tween_property(translation, "visible_ratio", 1, japanese.length() * 0.03)


func showbackgrounds(line):
	if line.has("bg"):
		background.texture = load(line["bg"])

	if line.has("hinata"):
		hinata.visible = line["hinata"]

	if line.has("kaito"):
		kaito.visible = line["kaito"]

	if line.has("kaito_pose"):
		kaito.texture = load(line["kaito_pose"])

	if line.has("hinata_pose"):
		hinata.texture = load(line["hinata_pose"])

	if line.has("reunion"):
		reunion.visible = line["reunion"]


func finsihstory():
	busy = true

	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, 1.2)
	await tween.finished

	get_tree().change_scene_to_file(NEXT_SCENE)
