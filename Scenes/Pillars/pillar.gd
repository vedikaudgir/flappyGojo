extends AnimatableBody2D

const SPEED := 250.0
const GAP_SIZE := 250.0
const PILLAR_WIDTH := 100.0
const SCREEN_HEIGHT := 1024.0

var stopped := false
var top_rect := Rect2()
var bottom_rect := Rect2()


func _ready():
	add_to_group("pillars")
	randomize_pillar()


func _physics_process(delta):
	if stopped:
		return

	position.x -= SPEED * delta

	if position.x < -PILLAR_WIDTH:
		queue_free()


func stop_moving():
	stopped = true


func randomize_pillar():
	var gap_y := randf_range(300.0, 650.0)

	var top_height := gap_y - GAP_SIZE / 2.0
	var bottom_start := gap_y + GAP_SIZE / 2.0
	var bottom_height := SCREEN_HEIGHT - bottom_start

	top_rect = Rect2(
		0,
		0,
		PILLAR_WIDTH,
		top_height
	)

	bottom_rect = Rect2(
		0,
		bottom_start,
		PILLAR_WIDTH,
		bottom_height
	)

	var top_shape := RectangleShape2D.new()
	top_shape.size = Vector2(PILLAR_WIDTH, top_height)

	$TopCollision.shape = top_shape
	$TopCollision.position = Vector2(
		PILLAR_WIDTH / 2.0,
		top_height / 2.0
	)

	var bottom_shape := RectangleShape2D.new()
	bottom_shape.size = Vector2(PILLAR_WIDTH, bottom_height)

	$BottomCollision.shape = bottom_shape
	$BottomCollision.position = Vector2(
		PILLAR_WIDTH / 2.0,
		bottom_start + bottom_height / 2.0
	)

	queue_redraw()


func _draw():
	draw_rect(top_rect, Color.WHITE)
	draw_rect(bottom_rect, Color.WHITE)
