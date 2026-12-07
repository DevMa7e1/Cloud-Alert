extends StaticBody2D

var inside = []
var picked_up_tarp: bool = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	inside.append(body)

func _on_area_2d_body_exited(body: Node2D) -> void:
	inside.remove_at(inside.find(body))

func _ready() -> void:
	$Carrot.og_parent = self

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)\
	and $"../../Cursor/Area2D" in inside\
	and $Sprite2D.texture == global.tx_dirt and global.carrot_seeds > 0 and\
	 $"../../RolledUpTarp/Area2D" not in inside and not $"../Tarp".visible\
	and not picked_up_tarp and not self.get_parent().picked_up_carrot:
		self.get_parent().put_seed_down = true
		global.carrot_seeds -= 1
		global.carrots[self] = global.Carrot.new(self)
		$Sprite2D.texture = global.tx_dirt_carrot1
	
	if $"../../Cursor/Area2D" in inside:
		if $"../Tarp".visible and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			$"../Tarp".hide()
			$"../../RolledUpTarp".show()
			$"../../RolledUpTarp".position = $"../../Cursor".position
			picked_up_tarp = true
		if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			picked_up_tarp = false
		elif self in global.carrots.keys():
			if global.carrots[self].growth == 4 and not self.get_parent().put_seed_down\
			and not self.get_parent().picked_up_carrot:
				self.get_parent().picked_up_carrot = true
				$Sprite2D.texture = global.tx_dirt
				global.carrots.erase(self)
				$Carrot.show()
				var carrotobj = $Carrot
				self.remove_child(carrotobj)
				$"../..".add_child(carrotobj)
				carrotobj.position = $"../../Cursor".position + Vector2(-24, 0)
				carrotobj.name = 'Carrot'+str(Time.get_ticks_msec())
				var new_carrot = preload("res://carrot.tscn").instantiate()
				self.add_child(new_carrot)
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

			if $"../../WeatherEngine".temperature < 5:
				global.carrots[self].health -= delta / 2.5 / global.carrots[self].multiplier * (5 - $"../../WeatherEngine".temperature)
			if $"../../WeatherEngine".temperature >= 12 and global.carrots[self].energy >= $"..".levels[global.carrots[self].growth][0]+10:
				global.carrots[self].health -= delta / 12.5 / global.carrots[self].multiplier * ($"../../WeatherEngine".temperature / 10.0)
			if $"../../WeatherEngine".raining and global.carrots[self].wetness >= $"..".levels[global.carrots[self].growth][1]+10:
				global.carrots[self].health -= delta / 10.0 / global.carrots[self].multiplier * ($"../../WeatherEngine".temperature / 10.0)

		if global.carrots[self].health <= 0:
				$Sprite2D.texture = global.tx_dirt
				global.carrots.erase(self)
