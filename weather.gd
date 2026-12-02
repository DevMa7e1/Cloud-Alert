extends Sprite2D

var image: Image
var value: int
var rainy_number: int

func _on_ready() -> void:
	image = Image.create_empty(500, 200, false, Image.FORMAT_RGB8)
	image.fill(Color.WHITE)
	value = randi_range(0, 194)
	rainy_number = randi_range(20, 80)
	for x in range(500):
		if randi_range(0, 100) < rainy_number:
			value -= randi_range(1, 10)
		else:
			value += randi_range(1, 10)
		if value > 194:
			rainy_number += randi_range(1, 10)
			if rainy_number > 80:
				rainy_number = randi_range(20, 80)
		elif value < 0:
			rainy_number -= randi_range(1, 10)
			if rainy_number < 20:
				rainy_number = randi_range(20, 80)
		value = max(0, min(194, value))
		for y in range(value, value+5):
			image.set_pixel(x, y, Color.BLACK)
	self.texture = ImageTexture.create_from_image(image)

func update_display() -> void:
	image = image.get_region(Rect2(1, 0, 500, 200))
	image.crop(500, 200)
	rainy_number = randi_range(20, 80)
	if randi_range(0, 100) < rainy_number:
		value -= randi_range(1, 10)
	else:
		value += randi_range(1, 10)
	if value > 194:
		rainy_number += randi_range(1, 10)
		if rainy_number > 80:
			rainy_number = randi_range(20, 80)
	elif value < 0:
		rainy_number -= randi_range(1, 10)
		if rainy_number < 20:
			rainy_number = randi_range(20, 80)
	value = max(0, min(194, value))
	for y in range(0, 200):
		if y < value or y > value+4:
			image.set_pixel(499, y, Color.WHITE)
	self.texture = ImageTexture.create_from_image(image)
