extends Node2D

func _input(event) -> void:
	$Cursor.position = get_global_mouse_position() + Vector2(16, 16)

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
