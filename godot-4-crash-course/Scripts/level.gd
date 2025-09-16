extends Node2D

# 1. load the sceness
var meteor_scene: PackedScene = load("res://Scenes/meteor.tscn")
var bullet_scene: PackedScene = load("res://Scenes/bullet.tscn")

var lives: int = 5
var invincible: bool = false

func _ready():
	# set up health in UI
	get_tree().call_group('ui', 'set_lives', lives)
	# junk
	var size := get_viewport().get_visible_rect().size
	var random_number := RandomNumberGenerator.new()
	for junk in $Junk.get_children():
		var random_x = random_number.randi_range(0, int(size.x))
		var random_y = random_number.randi_range(0, int(size.y))
		junk.position = Vector2(random_x, random_y)
		
		var random_size = random_number.randi_range(1, 2)
		junk.scale = Vector2(random_size, random_size)

func _on_timer_timeout() -> void:
	# 2. create a meteor instance scene every trigger
	var meteor = meteor_scene.instantiate()
	# 3. attach node to scene tree of level
	$Meteors.add_child(meteor)
	# connect the signals
	meteor.connect('collision', on_meteor_collision)
	
func on_meteor_collision():
	if !invincible:
		lives -= 1
		get_tree().call_group('ui', 'set_lives', lives)
		if lives < 1:
			get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
		invincible = true
	print("meteor hit")
	$Timers/IFrame.start()

func _on_player_bullet(pos) -> void:
	var bullet = bullet_scene.instantiate()
	$Bullets.add_child(bullet)
	bullet.position = pos

func _on_i_frame_timeout() -> void:
	invincible = false
	print("vincible")
