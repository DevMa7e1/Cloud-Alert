extends Node2D

var game_speed: float = 1

func _input(event) -> void:
	$Cursor.position = get_global_mouse_position() + Vector2(16, 16)

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	$AtmPressureDisplay/display/Timer.wait_time = game_speed
	$WeatherEngine/Timer.wait_time = game_speed / 10.0
