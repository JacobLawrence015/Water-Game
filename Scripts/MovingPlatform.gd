extends KinematicBody2D

export var speed = 100
export var distance = 200
export var movement = Vector2.RIGHT

var start_position
var direction = 1

func _ready():
	start_position = position
	movement = movement.normalized()

func _physics_process(delta):

	var velocity = movement * speed * direction

	position += velocity * delta

	var travelled = (position - start_position).dot(movement)

	if travelled >= distance:
		direction = -1

	elif travelled <= 0:
		direction = 1
		
func reset():
	position = start_position
	direction = 1
