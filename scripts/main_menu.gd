extends Node2D


func _ready() -> void:
	$Button/Start.grab_focus()  


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/story.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
