extends Area2D

@export var money_reward: int = 10
@export var progress_per_second: float = 40.0
@export var progress_bar: ProgressBar

var player_nearby: bool = false
var is_collecting: bool = false
var progress: float = 0.0
var money: int = 0

func _ready() -> void:
	if progress_bar == null and has_node("../CanvasLayer/ProgressBar"):
		progress_bar = $"../ProgressBar"

	if progress_bar:
		progress_bar.min_value = 0.0
		progress_bar.max_value = 100.0
		progress_bar.value = 0.0
		progress_bar.visible = false

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_nearby = true
		print("test")

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_nearby = false
		is_collecting = false
		progress = 0.0
		if progress_bar:
			progress_bar.value = 0.0
			progress_bar.visible = false

func _process(delta: float) -> void:
	if not player_nearby:
		return

	if Input.is_action_just_pressed("SpaceToMoney"):
		is_collecting = true
		if progress_bar:
			progress_bar.visible = true

	if is_collecting and Input.is_action_pressed("SpaceToMoney"):
		progress += progress_per_second * delta
		if progress_bar:
			progress_bar.value = progress
	elif is_collecting:
		# Nulstil hvis spilleren slipper knappen før 100
		is_collecting = false
		progress = 0.0
		if progress_bar:
			progress_bar.value = 0.0
			progress_bar.visible = false

	if progress >= 100.0:
		money += money_reward
		print("You earned $", money_reward)
		print("Total money: $", money)

		progress = 0.0
		is_collecting = false
		if progress_bar:
			progress_bar.value = 0.0
			progress_bar.visible = false
