extends CanvasLayer

var red_heart = load("res://Free Sprites/Retro Inventory/Original/Hearts_Red_1.png")
var time_elapsed := 0

func set_lives(number):
	for child in $MarginContainer2/HBoxContainer.get_children():
		child.queue_free()
		
	for i in number:
		var text_rect = TextureRect.new()
		text_rect.texture = red_heart
		$MarginContainer2/HBoxContainer.add_child(text_rect)


func _on_score_timer_timeout() -> void:
	time_elapsed += 1
	Global.score += 1
	$MarginContainer/Label.text = str(Global.score)
