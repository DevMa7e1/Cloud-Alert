extends Node2D

var inside = []

func _on_area_2d_area_entered(area: Area2D) -> void:
	if 'Carrot' in area.get_parent().name and area.get_parent().visible:
		inside.append(area)
		
func _on_area_2d_area_exited(_area: Area2D) -> void:
	pass

func _process(_delta: float) -> void:
	if len(inside) > 0 and not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var copy = inside
		for area in copy:
			inside.remove_at(inside.find(area))
			area.get_parent().hide()
			area.get_parent().position = Vector2(0, 0)
			area.get_parent().queue_free()
			global.carrot_seeds += randi_range(1, 3)
