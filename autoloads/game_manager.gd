extends Node

const MAIN = preload("res://scenes/ui/main/main.tscn")

const LEVELS = {
	1:  preload("res://scenes/levels/level_1.tscn"),
	2: preload("res://scenes/levels/level_2.tscn"),
}

const SCORE_SCREEN = preload("res://scenes/ui/score_screen/score_screen.tscn")

var launches = 0
var current_level = 0
var enemies_left
var levels_launches = {}

func add_level_launches():
	levels_launches[current_level] = launches

func increase_launches():
	launches += 1

func set_enemies_left(enemies):
	enemies_left = enemies
	
func decrease_enemies_left():
	enemies_left -= 1
	if enemies_left == 0:
		add_level_launches()
		SignalManager.level_completed.emit()

func laod_next_level():
	current_level += 1
	if current_level <= LEVELS.size():
		get_tree().change_scene_to_packed(LEVELS[current_level])
		launches = 0
	else:
		get_tree().change_scene_to_packed(SCORE_SCREEN)

func reset_game():
	get_tree().change_scene_to_packed(MAIN)
	current_level = 0
	launches = 0
