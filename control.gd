extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.level_1_go == true:
		$Panel/Button4.add_theme_color_override("font_color",Color.GREEN)
	if Global.level_2_go == true:
		$Panel/Button.add_theme_color_override("font_color",Color.GREEN)
	if Global.level_3_go == true:
		$Panel/Button2.add_theme_color_override("font_color",Color.GREEN)
	if Global.level_4_go == true:
		$Panel/Button3.add_theme_color_override("font_color",Color.GREEN)
		


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://node_2d.tscn")


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_1.tscn")


func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://level.tscn")


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://level_3.tscn")


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://level_4.tscn")


func _on_button_5_pressed() -> void:
	get_tree().change_scene_to_file("res://level_5.tscn")
