extends Node2D
var on_menu = false
@onready var last_f = $flor5
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.run_d = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var distance = last_f.get_node("Marker2D2").global_position.x -  $run_men/CollisionShape2D.global_position.x
	if distance < 600:
		var g = preload("res://flor.tscn").instantiate()
		add_child(g)
		var xz = last_f.get_node("Marker2D2").global_position - g.get_node("Marker2D").global_position
		g.global_position += xz
		last_f = g
	
	if Input.is_action_just_pressed("ui_cancel"):
		if on_menu :
			$CanvasLayer/CenterContainer/Panel.hide()
			get_tree().paused = false
			on_menu = false
		else:
			$CanvasLayer/CenterContainer/Panel.show()
			get_tree().paused = true
			on_menu = true
	
	
func _on_finish_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		Global.level_1_go = true
		get_tree().change_scene_to_file("res://win1.tscn")


func _on_button_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_edo_pressed() -> void:
	queue_free()
	


func _on_resume_pressed() -> void:
	$CanvasLayer/CenterContainer/Panel.hide()
	get_tree().paused = false
	on_menu = false
	


func _on_main_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://node_2d.tscn")


func _on_button_2_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_3_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_4_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_5_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_6_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_7_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_8_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_9_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_10_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_button_11_pressed() -> void:
	on_menu = true
	$CanvasLayer/CenterContainer/Panel.show()
	get_tree().paused = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		get_tree().change_scene_to_file("res://win2.tscn")
		Global.level_2_go = true


func _on_bodyxz_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		get_tree().change_scene_to_file("res://win_3.tscn")
		Global.level_3_go = true


func _on_portal_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		body.gravity = -1
		


func _on_portal_end_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		body.gravity = 1


func _on_finsih_body_entered(body: Node2D) -> void:
		if body.name == "run_men":
			get_tree().change_scene_to_file("res://win_4.tscn")
			Global.level_4_go = true


func _on_lox_gravity_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		Global.boost_jump = true
		


func _on_lox_gravity_body_exited(body: Node2D) -> void:
	if body.name == "run_men":
		Global.boost_jump = false


func _on_direction_run_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		body.gravity = -1
		Global.run_d = true
	


func _on_lavtxa_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		body.gravity = 1
		Global.run_d = false


func _on_vverx_body_entered(body: Node2D) -> void:
	if body.name == "run_men":
		body.gravity = -1
