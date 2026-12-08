extends Node2D
class_name Game

@export var ball : Ball

var players_impact_direction : Array[float] = [-1,-1]
var impact_increase : float = 1.5

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN

func _physics_process(_delta : float) -> void:
	if Input.is_action_pressed("player_0_up"):
		players_impact_direction[0] = max(players_impact_direction[0]-(impact_increase*_delta), -1)
	if Input.is_action_pressed("player_0_down"):
		players_impact_direction[0] = min(players_impact_direction[0]+(impact_increase*_delta), 1)
	if Input.is_action_pressed("player_1_up"):
		players_impact_direction[1] = max(players_impact_direction[1]-(impact_increase*_delta), -1)
	if Input.is_action_pressed("player_1_down"):
		players_impact_direction[1] = min(players_impact_direction[1]+(impact_increase*_delta), 1)

func _input(_event : InputEvent) -> void:
	# --- PLAYER 0 ---
	#if Input.is_action_pressed("player_0_up"):
		#players_impact_direction[0] = min(players_impact_direction[0]+impact_increase, 1)
	#if Input.is_action_pressed("player_0_down"):
		#players_impact_direction[0] = max(players_impact_direction[0]-impact_increase, -1)
	if Input.is_action_just_pressed("player_0_impact"):
		ball.impact(0, players_impact_direction)
	# --- PLAYER 1 ---
	#if Input.is_action_pressed("player_1_up"):
		#players_impact_direction[1] = min(players_impact_direction[1]+impact_increase, 1)
	#if Input.is_action_pressed("player_1_down"):
		#players_impact_direction[1] = max(players_impact_direction[1]-impact_increase, -1)
	if Input.is_action_just_pressed("player_1_impact"):
		ball.impact(1, players_impact_direction)
