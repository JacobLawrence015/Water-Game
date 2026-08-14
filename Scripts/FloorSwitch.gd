extends Area2D

export(NodePath) var door_path

onready var sprite = $Sprite
onready var door = get_node(door_path)
onready var ButtonSound = $ButtonSound
export(Texture) var off_texture
export(Texture) var on_texture

onready var ButtonTop = $ButtonTop
var CurrentButtonTop

func _ready():
	sprite.texture = off_texture
	CurrentButtonTop = ButtonTop.position


var activated = false

func _on_FloorSwitch_body_entered(body):

	if activated:
		return

	if body.name == "Player":
		activated = true
		sprite.texture = on_texture
		ButtonSound.play()
		ButtonTop.position.y += 4
		door.open()

func reset():

	activated = false
	sprite.texture = off_texture
	ButtonTop.position = CurrentButtonTop
