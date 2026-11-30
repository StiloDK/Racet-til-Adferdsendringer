extends Area2D

@export var money_reward: int = 10
@export var progress_per_press: float = 5.0

var player_nearby = false
var is_collecting = false
var progress = 0.0
var money = 0

@onready var progress_bar = $"../CanvasLayer/ProgressBar"

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body is CharacterBody2D:
		player_nearby = true
		print("test")

func _on_body_exited(body):
	if body is CharacterBody2D:
		player_nearby = false
		is_collecting = false
		progress_bar.visible = false

func _process(_delta):
	if player_nearby and Input.is_action_just_pressed("SpaceToMoney"):
		is_collecting = true
		progress_bar.visible = true

	if is_collecting and Input.is_key_pressed(KEY_SPACE):
		progress += progress_per_press
		progress_bar.value = progress

	if progress >= 100:
		money += money_reward
		print("You earned $", money_reward)
		print("Total money: $", money)

		progress = 0
		progress_bar.value = 0
		progress_bar.visible = false
		is_collecting = false
