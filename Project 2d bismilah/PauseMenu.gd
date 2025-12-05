extends Control

func _ready():
	visible = false

func _input(event):
	if event.is_action_pressed("ui_cancel"): # ESC
		toggle_pause()

func toggle_pause():
	get_tree().paused = !get_tree().paused
	visible = get_tree().paused

func _on_ResumeButton_pressed():
	toggle_pause()

func _on_QuitMenuButton_pressed():
	get_tree().paused = false
	get_tree().change_scene("res://MainMenu.tscn")
