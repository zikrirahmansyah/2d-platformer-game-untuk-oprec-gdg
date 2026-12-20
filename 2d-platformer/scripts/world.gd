extends Node2D

var score = 0

@onready var score_label = $HUD/HBoxContainer/ScoreLabel
@onready var end_screen = $EndScreen
@onready var result_label = $EndScreen/CenterContainer/VBoxContainer/ResultLabel
@onready var restart_button = $EndScreen/CenterContainer/VBoxContainer/RestartButton
@onready var music = $Music
@onready var sfx_coin = $SFXCoin
@onready var sfx_die = $SFXDie
@onready var sfx_win = $SFXWin


func _ready():
	end_screen.visible = false
	restart_button.pressed.connect(_on_restart)

func add_score():
	score += 1
	score_label.text = "x " + str(score)
	sfx_coin.play()

func lose():
	music.stop()
	sfx_die.play()
	show_end("Game Over!")
	
func win():
	music.stop()
	sfx_win.play()
	show_end("Menang!")
	
func _on_restart():
	get_tree().paused = false
	get_tree().reload_current_scene()
	
func show_end(text):
	result_label.text = text
	end_screen.visible = true
	get_tree().paused = true
