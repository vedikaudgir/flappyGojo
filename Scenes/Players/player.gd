extends CharacterBody2D

const GRAVITY := 1000.0
const JUMP_FORCE := -400.0


func _ready():
	$HitDetector.body_entered.connect(_on_body_entered)


func _physics_process(delta):
	velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_FORCE

	move_and_slide()


func _on_body_entered(body):
	if body.is_in_group("pillars"):
		game_over()


func game_over():
	get_tree().call_group("game", "game_over")
