extends Control

func _on_play_pressed():
	# Changer vers la scène principale du jeu
	get_tree().change_scene_to_file("res://Scene/main.tscn")

func _on_exit_pressed():
	# Quitter le jeu
	get_tree().quit()
