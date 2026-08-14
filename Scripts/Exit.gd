extends Area2D

signal level_completed

func _ready():
	monitoring = false
	yield(get_tree(), "idle_frame")
	monitoring = true

func _on_Exit_body_entered(body):
	if body.name == "Player":
		emit_signal("level_completed")
