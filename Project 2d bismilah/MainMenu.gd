extends Control

func _on_Play_pressed():
	get_tree().change_scene("res://world.tscn") # ganti dengan nama scene game kamu


func _on_Quit_pressed():
	get_tree().quit()

