extends Node2D



signal player_died

func KillZoneEntered(body):
	if body.name == "Player":
		emit_signal("player_died")



func _on_TopZone_body_entered(body):
	KillZoneEntered(body)


func _on_BottomZone_body_entered(body):
	KillZoneEntered(body)
