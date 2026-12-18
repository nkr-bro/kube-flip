extends CharacterBody2D

var speed = 300
var gravity = 1
var jump_s = Global.jump
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	up_direction = Vector2.UP* gravity
	if Global.run_d:
		velocity.x = speed * -1
		$Camera2D.position.x = 28
	else:
		velocity.x = speed  * 1
		$Camera2D.position.x = 284
	if not is_on_floor():
		velocity.y += 3200 * gravity * delta 
	if is_on_floor() and Input.is_action_pressed("jump"):
		jump_s = 700
		if gravity == -1:
			jump_s = 850
		if Global.boost_jump:
			jump_s = 1300

		velocity.y = -jump_s * gravity 
		
		var tween = create_tween()
		tween.tween_property($Sprite2D,"rotation_degrees",
		$Sprite2D.rotation_degrees + [90,180].pick_random(),0.2)
	move_and_slide()
