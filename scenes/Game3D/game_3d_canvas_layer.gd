extends CanvasLayer
class_name Game3DCanvasLayer

@export var player_0_impact_direction : TextureProgressBar
@export var player_1_impact_direction : TextureProgressBar

func set_progress_bars(_players_impact_direction : Array[float]) -> void:
	player_0_impact_direction.value = _players_impact_direction[0]
	player_1_impact_direction.value = _players_impact_direction[1]
