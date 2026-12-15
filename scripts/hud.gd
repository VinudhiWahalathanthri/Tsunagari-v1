extends CanvasLayer
## On-screen timer, coin counter, best score and the end-of-run results.
## The whole UI is built in code so it is easy to tweak here.

const FONT := preload("res://fonts/PixelOperator8.ttf")
const FONT_BOLD := preload("res://fonts/PixelOperator8-Bold.ttf")

var _time_label: Label
var _coin_label: Label
var _info_label: Label
var _hint_label: Label
var _panel: PanelContainer
var _result_label: Label
var _name_edit: LineEdit
var _board_label: Label
var _footer_label: Label
var _result: Dictionary
var _saved := false


func _ready() -> void:
	layer = 10
	_build_top_bar()
	_build_results_panel()
	GameState.coins_changed.connect(_on_coins_changed)
	GameState.run_finished.connect(_on_run_finished)
	_on_coins_changed(GameState.coins, GameState.total_coins)


func _process(_delta: float) -> void:
	_time_label.text = GameState.format_time(GameState.elapsed)
	_hint_label.visible = not GameState.started


func _unhandled_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key == null or not key.pressed or key.echo:
		return
	if key.keycode == KEY_R and not _name_edit.has_focus():
		get_viewport().set_input_as_handled()
		Engine.time_scale = 1.0
		get_tree().reload_current_scene()


func _on_coins_changed(collected: int, total: int) -> void:
	_coin_label.text = "Coins %d/%d" % [collected, total]
	_info_label.text = "Attempt %d   Best %d" % [GameState.attempts, GameState.best_score()]


func _on_run_finished(result: Dictionary) -> void:
	_result = result
	_saved = false
	var lines := PackedStringArray([
		"Time   %s" % GameState.format_time(result.time),
		"Coins  %d/%d" % [result.coins, result.total],
		"Score  %d" % result.score,
		"Medal  %s" % result.medal,
	])
	_result_label.text = "\n".join(lines)
	_board_label.text = _leaderboard_text()
	_footer_label.text = "Type your name and press Enter"
	_panel.visible = true
	_name_edit.text = ""
	_name_edit.editable = true
	_name_edit.grab_focus()


func _on_name_submitted(text: String) -> void:
	if _saved:
		return
	_saved = true
	var place := GameState.submit_run(text, _result)
	_name_edit.editable = false
	_name_edit.release_focus()
	_board_label.text = _leaderboard_text()
	if place == 1:
		_footer_label.text = "NEW HIGH SCORE!  Press R to play again"
	elif place > 0:
		_footer_label.text = "You placed #%d!  Press R to play again" % place
	else:
		_footer_label.text = "Not in the top 5 yet.  Press R to try again"


func _leaderboard_text() -> String:
	if GameState.leaderboard.is_empty():
		return "LEADERBOARD\n(no runs yet)"
	var lines := PackedStringArray(["LEADERBOARD"])
	for i in GameState.leaderboard.size():
		var e: Dictionary = GameState.leaderboard[i]
		lines.append("%d. %-12s %6d  %s" % [i + 1, e.name, e.score, GameState.format_time(e.time)])
	return "\n".join(lines)


func _make_label(size: int, bold := false) -> Label:
	var label := Label.new()
	var settings := LabelSettings.new()
	settings.font = FONT_BOLD if bold else FONT
	settings.font_size = size
	settings.outline_size = 6
	settings.outline_color = Color(0.08, 0.06, 0.04)
	label.label_settings = settings
	return label


func _build_top_bar() -> void:
	var bar := HBoxContainer.new()
	bar.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	bar.offset_left = 16
	bar.offset_right = -16
	bar.offset_top = 12
	bar.add_theme_constant_override("separation", 32)
	add_child(bar)

	_time_label = _make_label(24, true)
	bar.add_child(_time_label)
	_coin_label = _make_label(24, true)
	_coin_label.label_settings.font_color = Color(1.0, 0.85, 0.3)
	bar.add_child(_coin_label)
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bar.add_child(spacer)
	_info_label = _make_label(16)
	bar.add_child(_info_label)

	_hint_label = _make_label(16)
	_hint_label.text = "Move to start the clock  -  R restarts"
	_hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	_hint_label.offset_top = -48
	_hint_label.offset_bottom = -20
	_hint_label.offset_left = -400
	_hint_label.offset_right = 400
	add_child(_hint_label)


func _build_results_panel() -> void:
	_panel = PanelContainer.new()
	_panel.visible = false
	_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	_panel.custom_minimum_size = Vector2(560, 0)
	_panel.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_panel.grow_vertical = Control.GROW_DIRECTION_BOTH
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.1, 0.08, 0.06, 0.92)
	style.border_color = Color(0.85, 0.65, 0.3)
	style.set_border_width_all(4)
	style.set_content_margin_all(24)
	_panel.add_theme_stylebox_override("panel", style)
	add_child(_panel)

	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 14)
	_panel.add_child(box)

	var title := _make_label(32, true)
	title.text = "FINISHED!"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.label_settings.font_color = Color(1.0, 0.85, 0.3)
	box.add_child(title)

	_result_label = _make_label(20)
	box.add_child(_result_label)

	_name_edit = LineEdit.new()
	_name_edit.placeholder_text = "Your name"
	_name_edit.max_length = 12
	_name_edit.add_theme_font_override("font", FONT)
	_name_edit.add_theme_font_size_override("font_size", 20)
	_name_edit.text_submitted.connect(_on_name_submitted)
	box.add_child(_name_edit)

	_board_label = _make_label(16)
	box.add_child(_board_label)

	_footer_label = _make_label(16)
	_footer_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(_footer_label)
