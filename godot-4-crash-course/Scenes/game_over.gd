extends CanvasLayer

var level_scene: PackedScene = load("res://Scenes/level.tscn")

func _ready():
	$"MarginContainer2/Game Score Label".text = $"MarginContainer2/Game Score Label".text + str(Global.score)

func _input(event) -> void:
	if event.is_action_pressed("enter"):
		get_tree().change_scene_to_packed(level_scene)
		Global.score = 0
