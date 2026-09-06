extends AnimatableBody2D

const SPEED := 250.0
const GAP_SIZE := 250.0
const PILLAR_WIDTH := 120.0
const SCREEN_HEIGHT := 1024.0

const SUKUNA = preload("res://Assets/Sukuna.webp")
const MAHORAGA = preload("res://Assets/Mahoraga.webp")
const KENJAKU = preload("res://Assets/kenjaku.webp")

var stopped := false

var top_height := 0.0
var bottom_start := 0.0
var bottom_height := 0.0

var enemy_textures = [
	SUKUNA,
	MAHORAGA,
	KENJAKU
]


func _ready():
	add_to_group("pillars")
	randomize_pillar()


func _physics_process(delta):
	if stopped:
		return

	position.x -= SPEED * delta

	if position.x < -PILLAR_WIDTH - 300.0:
		queue_free()


func stop_moving():
	stopped = true


func randomize_pillar():
	var gap_y := randf_range(300.0, 650.0)

	top_height = gap_y - GAP_SIZE / 2.0
	bottom_start = gap_y + GAP_SIZE / 2.0
	bottom_height = SCREEN_HEIGHT - bottom_start

	var top_shape := RectangleShape2D.new()
	top_shape.size = Vector2(
		PILLAR_WIDTH,
		top_height
	)

	$TopCollision.shape = top_shape

	$TopCollision.position = Vector2(
		PILLAR_WIDTH / 2.0,
		top_height / 2.0
	)

	var bottom_shape := RectangleShape2D.new()
	bottom_shape.size = Vector2(
		PILLAR_WIDTH,
		bottom_height
	)

	$BottomCollision.shape = bottom_shape

	$BottomCollision.position = Vector2(
		PILLAR_WIDTH / 2.0,
		bottom_start + bottom_height / 2.0
	)

	var enemy_texture = enemy_textures[randi() % enemy_textures.size()]

	$TopEnemy.texture = enemy_texture
	$BottomEnemy.texture = enemy_texture

	var texture_size: Vector2 = enemy_texture.get_size()

	$TopEnemy.position = Vector2(
		PILLAR_WIDTH / 2.0,
		top_height / 2.0
	)

	$TopEnemy.scale = Vector2(
		PILLAR_WIDTH / texture_size.x,
		top_height / texture_size.y
	)

	$TopEnemy.rotation = PI


	$BottomEnemy.position = Vector2(
		PILLAR_WIDTH / 2.0,
		bottom_start + bottom_height / 2.0
	)

	$BottomEnemy.scale = Vector2(
		PILLAR_WIDTH / texture_size.x,
		bottom_height / texture_size.y
	)

	$BottomEnemy.rotation = 0.0


func _draw():
	pass
