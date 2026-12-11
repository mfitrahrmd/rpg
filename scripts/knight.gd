extends CharacterBody2D

@export var speed = 200.0

@onready var anim = $AnimatedSprite2D

var current_ground = 2

func _ready():
	set_ground(current_ground)

func _physics_process(delta: float):
	var input = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")	
	velocity = input * speed 
	move_and_slide()
	
	if input == Vector2.ZERO:
		anim.play("idle")
	else:
		anim.play("run")
		if absf(input.x) > 0.01:
			anim.flip_h = input.x < 0

func set_ground(ground):
	current_ground = clampi(ground, 2, 3)
	for i in range(1, 3 + 1):
		set_collision_mask_value(i, i == current_ground)
	
