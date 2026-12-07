extends StaticBody2D

var inside: Array[Area2D] = []

func _on_area_2d_area_entered(area: Area2D) -> void:
	inside.append(area)
func _on_area_2d_area_exited(area: Area2D) -> void:
	inside.remove_at(inside.find(area))

func _input(event: InputEvent) -> void:
	if $"../Cursor/Area2D" in inside and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)\
	and not $"../Garden".put_seed_down and not $"../Garden".picked_up_carrot:
		self.position = $"../Cursor".position
	var has_plot = false
	if self.visible:
		for i in inside:
			if 'Plot' in i.get_parent().name:
				has_plot = true
				break
		if has_plot and not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			self.hide()
			self.position = Vector2(64.0, 258.0)
			$"../Garden/Tarp".show()
