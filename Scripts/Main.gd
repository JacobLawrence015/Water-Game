extends Node2D

onready var level_container = $LevelContainer
onready var player = $Player
onready var level_complete = $CanvasLayer2/LevelComplete
var level_time = 0.0
var deaths = 0
var current_spawn = null
var current_level = null
onready var DeathSound = $DeathSound
onready var LevelCompleteSound = $LevelCompleteSound



var levels = [
	"res://Levels/Level1.tscn",
	"res://Levels/Level2.tscn",
	"res://Levels/Level3.tscn",
	"res://Levels/Level4.tscn",
	"res://Levels/Level5.tscn",
	"res://Levels/Level6.tscn",
	"res://Levels/Level7.tscn",
	"res://Levels/Level8.tscn",
	"res://Levels/Level9.tscn",
	"res://Levels/Level10.tscn",
	"res://Levels/Level11.tscn",
	"res://Levels/Level12.tscn",
	"res://Levels/Level13.tscn",
	"res://Levels/Level14.tscn",
	"res://Levels/Level15.tscn",
	"res://Levels/Level16.tscn",
	"res://Levels/Level17.tscn",
	"res://Levels/Level18.tscn",
	"res://Levels/Level19.tscn",
	"res://Levels/Level20.tscn",
	"res://Levels/Level21.tscn"
]


func _ready():
	level_complete.connect("next_level", self, "_on_next_level")
	level_complete.connect("level_select", self, "_on_level_select")
	start_level(Global.selected_level)
	
func _process(delta):
	if !get_tree().paused:
		level_time += delta

func start_level(level_number):
	level_time = 0
	deaths = 0
	
	load_level(level_number)

func load_level(level_number):

	var path = levels[level_number - 1]

	for child in level_container.get_children():
		child.queue_free()

	var level = load(path).instance()
	level_container.add_child(level)

	current_level = level
	current_spawn = level.get_node("SpawnPoint")

	player.reset()
	player.position = current_spawn.position

	var exit = level.get_node("Exit")
	exit.connect("level_completed", self, "_on_level_completed")

	var kill_zone = level.get_node("KillZone")
	kill_zone.connect("player_died", self, "_on_player_died")
	
	for child in level.get_children():
		if child.is_in_group("lava"):
			child.connect("player_died", self, "_on_player_died")
	
func _on_level_completed():
	if Global.selected_level < levels.size():
		if Global.selected_level + 1 > Global.highest_unlocked_level:
			Global.highest_unlocked_level = Global.selected_level + 1
		show_level_complete()
		
	else:
		get_tree().change_scene("res://Scenes/Levels.tscn")
	
func _input(event):
	if event.is_action_pressed("ui_cancel"):
		toggle_pause_menu()

func toggle_pause_menu():
	if $CanvasLayer/PauseMenu.visible:
		$CanvasLayer/PauseMenu.hide()
		get_tree().paused = false
	else:
		$CanvasLayer/PauseMenu.show()
		get_tree().paused = true

# ---------------  Pause Menu Buttons ---------------------
func _on_ResumeButton_pressed():
	toggle_pause_menu()

func _on_RestartButton_pressed():
	toggle_pause_menu()
	start_level(Global.selected_level)

func _on_LevelSelectButton_pressed():
	get_tree().paused = false
	get_tree().change_scene("res://Scenes/Levels.tscn")

func _on_MainMenuButton_pressed():
	get_tree().paused = false
	get_tree().change_scene("res://Scenes/Main Menu.tscn")
# ---------------------------------------------------------


func _on_player_died():
	deaths += 1
	reset_level()
	DeathSound.play()
	
	
	
func show_level_complete():
	LevelCompleteSound.play()
	level_complete.update_stats(level_time, deaths)
	level_complete.visible = true
	get_tree().paused = true

# ---------------  Level Complete Buttons  ----------------
func _on_next_level():
	get_tree().paused = false
	level_complete.visible = false
	Global.selected_level += 1
	start_level(Global.selected_level)
	
func _on_level_select():
	get_tree().paused = false
	get_tree().change_scene("res://Scenes/Levels.tscn")
# ---------------------------------------------------------

func reset_level():

	player.reset()
	player.position = current_spawn.position

	for child in current_level.get_children():
		if child.has_method("reset"):
			child.reset()
