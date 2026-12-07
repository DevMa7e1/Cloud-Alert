extends Sprite2D

var timer: float = 0
var direction: int = 0
var sunny: bool = false

func _process(delta: float) -> void:
	if direction != 0:
		timer += delta
	if direction == 1:
		self.modulate.a = min(0.15, timer / 20.0)
		if timer >= 3:
			direction = 0
			timer = 0
	if direction == -1:
		self.modulate.a = max(0, 0.15 - timer / 20.0)
		if timer >= 3:
			direction = 0
			timer = 0

func go_sunny() -> void:
	direction = 1
	sunny = true

func go_cloudy() -> void:
	direction = -1
	sunny = false
