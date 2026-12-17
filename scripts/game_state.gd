extends Node

signal coins_changed(collected: int, total: int)
signal run_finished(result: Dictionary)

var coins := 0
var total_coins := 0
var elapsed := 0.0

var started := false
var finished := false
var dead := false

var _sfx := {}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	for sound in ["coin", "hurt", "jump", "power_up"]:
		var player := AudioStreamPlayer.new()
		player.stream = load("res://sounds/%s.wav" % sound)
		player.volume_db = -6.0
		add_child(player)
		_sfx[sound] = player

	# Background music: quiet, looping, keeps playing across every scene
	var music := AudioStreamPlayer.new()
	music.stream = load("res://sounds/PerituneMaterial_Sakuya(chosic.com).mp3")
	if music.stream is AudioStreamMP3:
		music.stream.loop = true
	music.volume_db = -20.0
	add_child(music)
	music.play()


func _process(delta: float) -> void:
	if started and not finished and not dead:
		elapsed += delta


func start_level(coin_total: int) -> void:
	coins = 0
	total_coins = coin_total
	elapsed = 0.0

	started = false
	finished = false
	dead = false

	coins_changed.emit(coins, total_coins)


func begin_timer() -> void:
	if not started and not finished:
		started = true


func add_coin() -> void:
	coins += 1
	play_sfx("coin")
	coins_changed.emit(coins, total_coins)


func player_died() -> void:
	if dead or finished:
		return

	dead = true
	play_sfx("hurt")


func finish() -> void:
	if finished or dead:
		return

	finished = true
	play_sfx("power_up")

	run_finished.emit({
		"time": elapsed,
		"coins": coins,
		"total": total_coins
	})


func play_sfx(sound: String) -> void:
	if _sfx.has(sound):
		_sfx[sound].play()


static func format_time(t: float) -> String:
	var minutes := floori(t / 60.0)
	var seconds := fmod(t, 60.0)
	return "%d:%05.2f" % [minutes, seconds]
