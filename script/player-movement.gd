extends CharacterBody2D

@export var speed = 200
@onready var sprite = $AnimatedSprite2D

func _physics_process(delta):
	var input_vector = Vector2.ZERO
	input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	input_vector = input_vector.normalized()
	
	velocity = input_vector * speed
	move_and_slide()
	
	# animasyon
	if input_vector == Vector2.ZERO:
		sprite.play("idle") # default idle
	else:
		if input_vector.y > 0:
			sprite.play("run")
		elif input_vector.y < 0:
			sprite.play("run")
		elif input_vector.x > 0:
			sprite.play("run")
		elif input_vector.x < 0:
			sprite.play("run")
