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
	
	if $"../../Cursor/Area2D" in inside:
		if self in global.carrots.keys():
			$"..".show_stats = true
			var carrot = global.carrots[self]
			if carrot.growth < 4:
				$"../../Frame/Label".text = 'LVL ' + str(carrot.growth)\
				+ '\nENG: '+str(int(carrot.energy)) \
				+ '\nWATER: ' + str(int(carrot.wetness))
			else:
				$"../../Frame/Label".text = 'MATURE'
			$"../../Frame".position = $"../../Cursor".position + Vector2(64, 32)
	
	if self in global.carrots.keys():
		if $"../../WeatherEngine".raining:
			global.carrots[self].wetness += delta
		elif $"../../WeatherEngine".temperature >= 12:
			global.carrots[self].energy += delta
