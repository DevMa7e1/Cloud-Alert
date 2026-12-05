extends StaticBody2D

var inside = []

func _on_area_2d_body_entered(body: Node2D) -> void:
	inside.append(body)

func _on_area_2d_body_exited(body: Node2D) -> void:
	inside.remove_at(inside.find(body))

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)\
	and $"../../Cursor/Area2D" in inside\
	and $Sprite2D.texture == global.tx_dirt and global.carrot_seeds > 0:
		global.carrot_seeds -= 1
		global.carrots[self] = global.Carrot.new(self)
		$Sprite2D.texture = global.tx_dirt_with_carrot
	
	if self in global.carrots.keys():
		if $"../../WeatherEngine".raining:
			global.carrots[self].wetness += delta
		else:
			global.carrots[self].energy += delta
