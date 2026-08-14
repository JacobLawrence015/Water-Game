extends StaticBody2D

onready var sprite = $Sprite
onready var collision = $CollisionShape2D

export(Texture) var closed_texture
export(Texture) var open_texture

var opened = false

func _ready():
	sprite.texture = closed_texture

func open():

	if opened:
		return

	opened = true

	sprite.texture = open_texture
	collision.set_deferred("disabled", true)
	print("Door collision disabled:", collision.disabled)
	
func reset():

	opened = false

	sprite.texture = closed_texture
	collision.disabled = false
