extends Node2D

var show_stats = false
var picked_up_carrot = false
var put_seed_down = false

func _ready() -> void:
	for x in range(4):
		var start = 0
		if x == 0:
			start = 1
		for y in range(start, 4):
			var new_plot = $Plot1.duplicate()
			new_plot.position = $Plot1.position + Vector2(x*32, y*32)
			new_plot.name = 'Plot'+str(y+x*4+1)
			self.add_child(new_plot)

const levels = [[30, 15], [60, 20], [80, 20], [60, 30]]

func _process(_delta: float) -> void:
	for own in global.carrots.keys():
		var carrot = global.carrots[own]
		if carrot.growth < 4:
			if levels[carrot.growth][0] <= carrot.energy and levels[carrot.growth][1] <= carrot.wetness:
				carrot.energy -= levels[carrot.growth][0]
				carrot.wetness -= levels[carrot.growth][1]
				carrot.growth += 1
				match (carrot.growth):
					1:
						carrot.parent.get_child(0).texture = global.tx_dirt_carrot1
					2:
						carrot.parent.get_child(0).texture = global.tx_dirt_carrot2
					3:
						carrot.parent.get_child(0).texture = global.tx_dirt_carrot3
					4:
						carrot.parent.get_child(0).texture = global.tx_dirt_carrot4
	$"../Frame".visible = show_stats
	show_stats = false
	if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if picked_up_carrot:
			picked_up_carrot = false
		if put_seed_down:
			put_seed_down = false
