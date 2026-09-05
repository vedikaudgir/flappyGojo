extends Node2D

const PILLAR_SCENE = preload("res://Scenes/Pillars/Pillar.tscn")

const SPAWN_INTERVAL := 1.8
const SPAWN_X := 650.0

var game_over_state := false
var spawn_timer: Timer


func _ready():
	add_to_group("game")

	spawn_timer = Timer.new()
	spawn_timer.wait_time = SPAWN_INTERVAL
	spawn_timer.timeout.connect(spawn_pillar)
	add_child(spawn_timer)

	spawn_pillar()
	spawn_timer.start()


func spawn_pillar():
	if game_over_state:
		return

	var pillar = PILLAR_SCENE.instantiate()
	pillar.position = Vector2(SPAWN_X, 0)
	add_child(pillar)


func game_over():
	if game_over_state:
		return

	game_over_state = true
	spawn_timer.stop()

	get_tree().call_group("pillars", "stop_moving")

	print("GAME OVER LOSER")
