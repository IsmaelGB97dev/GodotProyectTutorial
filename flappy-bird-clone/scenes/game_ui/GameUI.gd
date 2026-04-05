extends CanvasLayer
class_name GameIU

@onready var score_label: Label = %ScoreLabel
@onready var start_menu: Control = %StartMenu
@onready var game_over_menu: VBoxContainer = %GameOverMenu

#Referencia a imagenes de las medallas
const MEDAL_GOLD = preload("uid://c5q8rpg33holx")
const MEDAL_SILVER = preload("uid://be7nyiw44n3bu")
const MEDAL_BRONZE = preload("uid://b2akkjgeahful")

@onready var current_score: Label = %CurrentScore
@onready var highscore: Label = %Highscore
@onready var medal_img: TextureRect = %MedalImg


func _ready() -> void:
	score_label.text = "0"
	
func update_score(value: int) -> void:
	score_label.text = str(value)

func calculate_score(score: int, high: int) -> void:
	current_score.text = str(score)
	highscore.text = str(high)
	if score >= 20:
		medal_img.texture = MEDAL_GOLD
	elif  score >= 10:
		medal_img.texture = MEDAL_SILVER
	else:
		medal_img.texture = MEDAL_BRONZE
	
func game_over() -> void:
	game_over_menu.show()
	score_label.hide()
	
func _on_play_button_pressed() -> void:
	get_tree().reload_current_scene()
