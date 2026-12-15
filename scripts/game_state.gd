extends Node

signal coins_changed(collected: int, total: int)
signal run_finished(result: Dictionary)

const SAVE_PATH := "user://leaderboard.save"
const MAX_ENTRIES := 5

const PAR_TIME := 150.0

var coins := 0
var total_coins := 0
var elapsed := 0.0
var attempts := 0
var started := false
var finished := false
var dead := false
var leaderboard: Array = []

var _sfx := {}

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for sound in ["coin", "hurt", "jump", "power_up"]:
		var player := AudioStreamPlayer.new()
		player.stream = load("res://sounds/%s.wav" % sound)
		player.volume_db = -6.0
		add_child(player)
		_sfx[sound] = player
	_load_leaderboard()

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
	attempts += 1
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
	var score := score_for(coins, elapsed)
	var result := {
		"time": elapsed,
		"coins": coins,
		"total": total_coins,
		"score": score,
		"medal": medal_for(coins, elapsed),
		"rank": _rank_of(score),
	}
	run_finished.emit(result)

func score_for(coin_count: int, time: float) -> int:
	return coin_count * 50 + maxi(0, int((PAR_TIME - time) * 40.0))

func medal_for(coin_count: int, time: float) -> String:
	if coin_count >= total_coins and time <= 90.0:
		return "GOLD"
	if coin_count >= int(total_coins * 0.75) and time <= 120.0:
		return "SILVER"
	return "BRONZE"
	
func submit_run(player_name: String, result: Dictionary) -> int:
	var entry := {
		"name": player_name.strip_edges().substr(0, 12),
		"score": result.score,
		"time": result.time,
		"coins": result.coins,
	}
	if entry.name == "":
		entry.name = "Player"
	leaderboard.append(entry)
	leaderboard.sort_custom(func(a, b): return a.score > b.score)
	var place := leaderboard.find(entry) + 1
	leaderboard = leaderboard.slice(0, MAX_ENTRIES)
	_save_leaderboard()
	return place if place <= MAX_ENTRIES else 0

func best_score() -> int:
	return leaderboard[0].score if not leaderboard.is_empty() else 0

func play_sfx(sound: String) -> void:
	if _sfx.has(sound):
		_sfx[sound].play()

static func format_time(t: float) -> String:
	var minutes := floori(t / 60.0)
	var seconds := fmod(t, 60.0)
	return "%d:%05.2f" % [minutes, seconds]

func _rank_of(score: int) -> int:
	var rank := 1
	for entry in leaderboard:
		if entry.score >= score:
			rank += 1
	return rank

func _load_leaderboard() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return
	var data = JSON.parse_string(file.get_as_text())
	if data is Array:
		leaderboard = data

func _save_leaderboard() -> void:
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(leaderboard))
