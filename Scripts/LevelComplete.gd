extends Control

signal next_level
signal level_select

func _on_Next_pressed():
	emit_signal("next_level")

func _on_LevelSelect_pressed():
	emit_signal("level_select")

func update_stats(time, deaths):
	$Panel/TimeLabel.text = format_time(time)
	$Panel/DeathLabel.text = "Deaths: %d" % deaths
	
func format_time(seconds):
	var mins = int(seconds / 60)
	var secs = int(seconds) % 60
	var hundredths = int((seconds - int(seconds)) * 100)
	
	return "%02d:%02d.%02d" % [mins, secs, hundredths]
