extends Area2D


signal player_died

func _on_Lava_body_entered(body):
	print("entered")
	if body.name == "Player":
		print("signal")
		emit_signal("player_died")
