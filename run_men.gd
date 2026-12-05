extends CharacterBody2D

var speed = 300
var gravity = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	up_direction = Vector2.UP* gravity

	if not is_on_floor():
		velocity.y += 3200 * gravity * delta
	velocity.x = speed
	if is_on_floor() and Input.is_action_pressed("jump"):
		if gravity == 1:
			velocity.y -= 700 
		elif gravity == -1:
			velocity.y = 850
		
		velocity.x = speed
		var tween = create_tween()
		tween.tween_property($Sprite2D,"rotation_degrees",
		$Sprite2D.rotation_degrees + [90,180].pick_random(),0.2)
	move_and_slide()
