extends Node2D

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
