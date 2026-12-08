extends CharacterBody2D
class_name Ball

@export var trail : Line2D

var slowdown_force : float = 1.0
var base_impact_force : float = 400.0

var direction_x : float = 0.0
var impact_speed : float = 0.0

var last_player_impact : int = -1
var last_bounce_floor : int = -1
var last_velocity_x : float = 0.0
var last_velocity_y : float = 0.0
var hit_floor_after_impact : bool = false
var can_move : bool = true

func _ready() -> void:
	initial_impact()

func _physics_process(_delta : float) -> void:
	trail.add_point(global_position)
	if trail.points.size() > 50:
		trail.remove_point(0)
	if !can_move:
		return
	if velocity.x != 0.0:
		last_velocity_x = velocity.x
	if velocity.y != 0.0:
		last_velocity_y = velocity.y
	if !is_on_floor():
		velocity += get_gravity() * _delta
	else:
		floor_bounce()
	velocity.x = direction_x * impact_speed
	ball_slowdown()
	if is_on_wall():
		net_bounce()
	if is_ball_off_arena():
		if hit_floor_after_impact:
			if last_bounce_floor == last_player_impact:
				point(0 if last_player_impact == 1 else 1)
			else:
				point(last_player_impact)
		else:
			point(0 if last_player_impact == 1 else 1)
	move_and_slide()

func ball_slowdown() -> void:
	impact_speed = max(impact_speed-slowdown_force, 0)

func floor_bounce() -> void:
	velocity.y = -last_velocity_y/2.0
	if last_player_impact != -1 && global_position.y > 260.0:
		hit_floor_after_impact = true
	var actual_floor_bounce = -1
	if global_position.y > 260.0:
		actual_floor_bounce = 0 if global_position.x < 320.0 else 1
		if last_bounce_floor == actual_floor_bounce:
			point(0 if last_bounce_floor == 1 else 1)
			return
		last_bounce_floor = actual_floor_bounce
	if last_velocity_y < 0.0:
		return

func net_bounce() -> void:
	direction_x *= -1
	velocity.x = -velocity.x/2.0

func impact(_player : int, _players_impact_direction : Array[float]) -> void:
	var ball_hit : bool = false
	if last_player_impact == _player:
		return
	if _player == 0:
		if global_position.x <= 320.0 - 4.0:
			velocity.y = _players_impact_direction[0] * base_impact_force
			hit_floor_after_impact = false
			can_move = true
			last_player_impact = _player
			impact_speed = base_impact_force + abs(abs(_players_impact_direction[0]) - 1) * (base_impact_force/7*5)
			direction_x = 1
			ball_hit = true
	if _player == 1:
		if global_position.x >= 320.0 + 4.0:
			velocity.y = _players_impact_direction[1] * base_impact_force
			hit_floor_after_impact = false
			can_move = true
			last_player_impact = _player
			impact_speed = base_impact_force + abs(abs(_players_impact_direction[1]) - 1) * (base_impact_force/7*5)
			direction_x = -1
			ball_hit = true
	if _player != last_bounce_floor && ball_hit:
		last_bounce_floor = -1

func initial_impact() -> void:
	velocity.y -= 200.0
	direction_x = randf_range(-1.0, 1.0)
	if abs(direction_x) <= 0.2:
		direction_x = 0.2 * direction_x/abs(direction_x)
	impact_speed = randf_range(100.0, 150.0)

func point(_player : int) -> void:
	for c : int in trail.points.size():
		trail.remove_point(0)
	if _player == 0:
		global_position = Vector2(320.0-180.0, 220.0)
	if _player == 1:
		global_position = Vector2(320.0+180.0, 220.0)
	velocity = Vector2.ZERO
	direction_x = 0.0
	impact_speed = 0.0
	last_player_impact = -1
	last_bounce_floor = -1
	last_velocity_x = 0.0
	last_velocity_y = 0.0
	hit_floor_after_impact = false
	can_move = false

func is_ball_off_arena() -> bool:
	if global_position.y > 400.0 || global_position.x > 640.0+16.0 || global_position.x < -16.0:
		return true
	return false
