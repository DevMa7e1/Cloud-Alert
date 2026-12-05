extends StaticBody2D

var inside = []
var picked_up_tarp: bool = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	inside.append(body)

func _on_area_2d_body_exited(body: Node2D) -> void:
	inside.remove_at(inside.find(body))

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)\
	and $"../../Cursor/Area2D" in inside\
	and $Sprite2D.texture == global.tx_dirt and global.carrot_seeds > 0 and\
	 $"../../RolledUpTarp/Area2D" not in inside and not $"../Tarp".visible and not picked_up_tarp:
		global.carrot_seeds -= 1
		global.carrots[self] = global.Carrot.new(self)
		$Sprite2D.texture = global.tx_dirt_with_carrot
	
	if $"../../Cursor/Area2D" in inside:
		if $"../Tarp".visible and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			$"../Tarp".hide()
			$"../../RolledUpTarp".show()
			$"../../RolledUpTarp".position = $"../../Cursor".position
			picked_up_tarp = true
		if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			picked_up_tarp = false
		if self in global.carrots.keys():
			$"..".show_stats = true
			var carrot = global.carrots[self]
			if carrot.growth < 4:
				$"../../Frame/Label".text = str(round(carrot.health*10)/10) + ' HP'\
				+ '\nENRGY: '+str(int(carrot.energy)) \
				+ '\nWATER: ' + str(int(carrot.wetness))
			else:
				$"../../Frame/Label".text = 'MATURE'
			$"../../Frame".position = $"../../Cursor".position + Vector2(64, 32)
	
	if self in global.carrots.keys():
		if global.carrots[self].growth < 4 and not $"../Tarp".visible:
			if $"../../WeatherEngine".raining and global.carrots[self].wetness < $"..".levels[global.carrots[self].growth][1]+10:
				global.carrots[self].wetness += delta * global.carrots[self].multiplier
			if $"../../WeatherEngine".temperature >= 12 and global.carrots[self].energy < $"..".levels[global.carrots[self].growth][0]+10:
				global.carrots[self].energy += delta * global.carrots[self].multiplier
		if not $"../Tarp".visible:
			if $"../../WeatherEngine".temperature < 5:
				global.carrots[self].health -= delta / 2.5 / global.carrots[self].multiplier * (5 - $"../../WeatherEngine".temperature)
			if $"../../WeatherEngine".temperature >= 12 and global.carrots[self].energy >= $"..".levels[global.carrots[self].growth][0]+10:
				global.carrots[self].health -= delta / 12.5 / global.carrots[self].multiplier * ($"../../WeatherEngine".temperature / 10.0)
			if $"../../WeatherEngine".raining and global.carrots[self].wetness >= $"..".levels[global.carrots[self].growth][1]+10:
				global.carrots[self].health -= delta / 10.0 / global.carrots[self].multiplier * ($"../../WeatherEngine".temperature / 10.0)
