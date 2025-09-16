extends Area2D

@export var movement_speed: int
@export var rotation_speed: int
@export var direction_x: float

signal collision

func _ready() -> void:
	var random_number := RandomNumberGenerator.new()
	
	var path: String = "res://Free Sprites/Humble Gift - Paper UI System v1.1/Sprites/Content/4 Buttons/Sliced/" + str(random_number.randi_range(1, 9)) + ".png"
	$MeteorImage.texture = load(path)
	
	# start position
	var width = get_viewport().get_visible_rect().size[0]
	# spawn on an x between 0 and screen width
	var random_x = random_number.randi_range(0, width)
	var random_y = random_number.randi_range(-150, -50)
	
	position = Vector2(random_x, random_y)
	
	# speed, rotation, and direction
	movement_speed = random_number.randi_range(200, 500)
	rotation_speed = random_number.randi_range(0, 5)
	direction_x = random_number.randi_range(-1, 1)

func _process(delta):
	position += Vector2(direction_x, 1.0) * movement_speed * delta
	$MeteorImage.rotation += rotation_speed * delta

func _on_body_entered(_body: Node2D) -> void:
	collision.emit()

func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	queue_free()
	Global.score += 5
