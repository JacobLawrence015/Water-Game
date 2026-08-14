extends Control


func _ready():
	for button in get_children():
		if button is Button:
			button.connect("pressed", self, "_on_level_button_pressed", [button])

func _on_level_button_pressed(button):
	var level_number = int(button.name.replace("Level", ""))
	
	Global.selected_level = level_number
	get_tree().change_scene("res://Scenes/Main.tscn")
