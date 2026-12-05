extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_levels_pressed() -> void:
	get_tree().change_scene_to_file("res://control.tscn")


func _on_main_pressed() -> void:
	get_tree().change_scene_to_file("res://node_2d.tscn")


func _on_quit_pressed() -> void:
	queue_free()


func _on_quit_2_pressed() -> void:
	get_tree().change_scene_to_file("res://level_3.tscn")
