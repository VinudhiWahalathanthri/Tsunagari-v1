
extends Control

const NEXT_SCENE = "res://scenes/Level1.tscn"

var dialogue = [
		{
		"name": "Narrator",
		"text": "Long ago, in ancient Japan, there was a kingdom hidden deep within the mountains...",
		"translation": "昔々、日本の山奥深くに、ひっそりと佇む王国がありました……",
		"bg": "res://sprites/Story/bg-outside.png",
		"hinata": false,
		"kaito": false
	},
	{
		"name": "Narrator",
		"text": "There lived the royal family's only daughter, Princess Hinata. There was also Knight Kaito, the youngest of all the guards in the palace.",
		"translation": "そこには王家の一人娘、ヒナタ姫が暮らしていました。そして宮殿には、衛兵の中で最も若い騎士、カイトもいました。"
	},
	{
		"name": "Hinata",
		"text": "Kaito... the sparring match won't win itself, you know.",
		"translation": "カイト……稽古の勝負は、放っておいても勝てないわよ。",
		"fade": true,
		"bg": "res://sprites/Story/bg-inside.png",
		"hinata": true,
		"kaito": true
	},
	{
		"name": "Kaito",
		"text": "Some of us have actual guard duty, Princess.",
		"translation": "姫様。警備の仕事がある者もいるんですよ。"
	},
	{
		"name": "Hinata",
		"text": "Kaito... my parents have decided. I'm to marry the son of the Dragon Kingdom.",
		"translation": "カイト……両親が決めたの。私は龍の国の王子と結婚することになったわ。"
	},
	{
		"name": "Kaito",
		"text": "Princess... is that what you want?",
		"translation": "姫様……それが本当に望みなのですか？"
	},
	{
		"name": "Hinata",
		"text": "No! I've never even met him. I won't marry someone just to please the court.",
		"translation": "いいえ！会ったことすらないのよ。宮廷のためだけに、知らない人と結婚なんてしたくない！"
	},
	{
		"name": "Hinata",
		"text": "If they force me, I'll run away. I mean it.",
		"translation": "無理やり結婚させるというのなら、私は逃げるわ。本気よ。"
	},
	{
		"name": "Kaito",
		"text": "Please, Princess, don't do anything reckless.",
		"translation": "お願いです、姫様。無茶だけはしないでください。"
	},
		{
		"name": "Narrator",
		"text": "The next morning...",
		"translation": "そして、翌朝……",
		"fade": true,
		"bg": "res://sprites/Story/bg-corridor.png",
		"hinata": false,
		"kaito": false
	},
	{
		"name": "Kaito",
		"text": "Princess? ... Damn it! Foolish girl.",
		"translation": "姫様？……くそっ！無茶なことを……！",
		"kaito": true,
		"kaito_pose": "res://sprites/Story/kaito2.png"
	},
	{
		"name": "Kaito",
		"text": "She really did it. I have to find her before something happens to her!",
		"translation": "本当に逃げ出したのか。何か起きる前に、彼女を見つけなければ！"
	}
]

@onready var background: TextureRect = $Background
@onready var hinata: TextureRect = $Hinata
@onready var kaito: TextureRect = $Kaito
@onready var name_label: Label = $DialogBox/VBoxContainer/Name
@onready var content: Label = $DialogBox/VBoxContainer/Content
@onready var color_rect: ColorRect = $ColorRect
@onready var translation: Label = $DialogBox/VBoxContainer/Translation

var current_line = 0
var typing
var busy = false


func _ready():
	color_rect.modulate.a = 0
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

	if line.get("fade", false):
		await fadeandchange(line)
	else:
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
	typing.tween_property(translation, "visibile_ratio", 1, japanese.length() * 0.03)

func showbackgrounds(line):
	if line.has("bg"):
		background.texture = load(line["bg"])
	if line.has("hinata"):
		hinata.visible = line["hinata"]
	if line.has("kaito"):
		kaito.visible = line["kaito"]
	if line.has("kaito_pose"):
		kaito.texture = load(line["kaito_pose"])

func next_morning():
	busy = true

	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1, 0.8)
	await tween.finished

	hinata.hide()

	await get_tree().create_timer(0.6).timeout

	tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 0, 0.8)
	await tween.finished

	busy = false

func fadeandchange(line):
	busy = true

	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1, 0.8)
	await tween.finished

	showbackgrounds(line)

	await get_tree().create_timer(0.6).timeout

	tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 0, 0.8)
	await tween.finished

	busy = false

func finsihstory():
	busy = true

	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, 1.2)
	await tween.finished

	get_tree().change_scene_to_file(NEXT_SCENE)
