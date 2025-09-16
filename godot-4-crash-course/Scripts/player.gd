extends CharacterBody2D # required, and needs to match node script is attached to

@export var movespeed: int = 350
@export var turnspeed: int = 5

signal bullet(pos)
var shoot_cooldown: bool = false

# Called when the node enters the scene tree for the first time.
# like an init basically
func _ready() -> void:
	const start_x = 500
	const start_y = 500
	position = Vector2(start_x, start_y)

# Called every frame. 'delta' is the elapsed time since the previous frame.
# runs on every frame of the game and delta is framerate
func _process(delta: float) -> void:
	_handle_shooting()
	_handle_movement()
	$PlayerImage.rotation += _handle_rotation() * delta
	
func _handle_movement():
	var direction = Input.get_vector("a", "d", "w", "s")
	velocity = direction * movespeed
	move_and_slide()
	
func _handle_rotation():
	var current_rotation = 0
	if Input.is_action_pressed("left"):
		current_rotation += -1 * turnspeed
	if Input.is_action_pressed("right"):
		current_rotation += 1 * turnspeed
	return current_rotation
	
func _handle_shooting():
	if Input.is_action_pressed("shoot") and !shoot_cooldown:
		bullet.emit($BulletStartPosition.global_position)
		$BulletSound.play()
		shoot_cooldown = true
		$BulletTimer.start()

func _on_bullet_timer_timeout() -> void:
	shoot_cooldown = false
