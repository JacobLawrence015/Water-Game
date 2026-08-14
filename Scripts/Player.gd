extends KinematicBody2D

onready var HeatSound = $HeatSound
onready var CoolSound = $CoolSound

var velocity = Vector2()
var floor_normal = Vector2.UP
var gravity = 1400
var jump = -500
var speed = 250
var acceleration = 0
var friction = 0


onready var sprite = $Sprite
var textures = {
	State.WATER: preload("res://Assets/Water.png"),
	State.ICE: preload("res://Assets/Ice.png"),
	State.STEAM: preload("res://Assets/Steam.png")
}

enum State {
	WATER,
	ICE,
	STEAM
}

var state = State.WATER

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func _physics_process(delta):

	velocity.y += gravity * delta


	if state == State.ICE:

		var direction = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")

		if direction != 0:
			velocity.x += direction * acceleration * delta

			velocity.x = clamp(velocity.x, -speed, speed)

		else:
			if velocity.x > 0:
				velocity.x -= friction * delta
				if velocity.x < 0:
					velocity.x = 0

			elif velocity.x < 0:
				velocity.x += friction * delta
				if velocity.x > 0:
					velocity.x = 0

	else:

		velocity.x = 0

		if Input.is_action_pressed("ui_right"):
			velocity.x = speed

		if Input.is_action_pressed("ui_left"):
			velocity.x = -speed

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump


	velocity = move_and_slide(velocity, floor_normal)


func change_state(new_state):
	state = new_state
	sprite.texture = textures[state]
	update_physics()
	
func update_physics():
	
	match state:
		
		State.WATER:
			gravity = 1400
			floor_normal = Vector2.UP
			jump = -500
			speed = 250

		State.ICE:
			gravity = 1400
			floor_normal = Vector2.UP
			jump = -500
			acceleration = 150
			friction = 15
			speed = 450

		State.STEAM:
			gravity = -1400
			floor_normal = Vector2.DOWN
			jump = 500
			speed = 250

func heat():
	match state:
		State.ICE:
			change_state(State.WATER)
			HeatSound.play()
		State.WATER:
			change_state(State.STEAM)
			HeatSound.play()

		State.STEAM:
			pass

func cool():
	match state:
		State.STEAM:
			change_state(State.WATER)
			CoolSound.play()
		State.WATER:
			change_state(State.ICE)
			CoolSound.play()
		State.ICE:
			pass

func reset():
	change_state(State.WATER)
	velocity = Vector2.ZERO
