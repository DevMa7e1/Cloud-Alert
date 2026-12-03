extends Node2D

var image: Image
var value: int
var rainy_number: int
var history: Array = []

func write_down(val: int) -> void:
	if len(history) < 360:
		history.append(val)
	else:
		history.remove_at(0)
		history.append(val)

func set_display(img: Image):
	var full: Image = img.duplicate()
	for x in range(0, 200, 2):
		full.set_pixel(141, x, Color.NAVY_BLUE)
		full.set_pixel(140, x, Color.NAVY_BLUE)
		full.set_pixel(139, x, Color.NAVY_BLUE)
	$"../AtmPressureDisplay/display".texture = ImageTexture.create_from_image(full)

func _ready() -> void:
	image = Image.create_empty(500, 200, false, Image.FORMAT_RGB8)
	image.fill(Color.WHITE)
	value = randi_range(0, 194)
	rainy_number = randi_range(20, 80)
	instability = 3
	for x in range(500):
		var last = value;
		if randi_range(0, 100) < rainy_number:
			value -= randi_range(1, instability)
		else:
			value += randi_range(1, instability)
		write_down(value)
		if value > 194:
			rainy_number += randi_range(1, 10)
			if rainy_number > 80:
				rainy_number = 75
		elif value < 0:
			rainy_number -= randi_range(1, 10)
			if rainy_number < 20:
				rainy_number = 25
		value = max(0, min(194, value))
		var start = last
		var stop =  value
		if last > value:
			start = value
			stop = last
		for y in range(start, stop+1):
			image.set_pixel(x, y, Color.BLACK)
	set_display(image)

func update_display() -> void:
	image = image.get_region(Rect2(1, 0, 500, 200))
	image.crop(500, 200)
	var last = value;
	if randi_range(0, 100) < rainy_number:
		value -= randi_range(1, instability)
	else:
		value += randi_range(1, instability)
	write_down(value)
	if value > 194:
		rainy_number += randi_range(1, 10)
		if rainy_number > 80:
			rainy_number = 75
	elif value < 0:
		rainy_number -= randi_range(1, 10)
		if rainy_number < 20:
			rainy_number = 25
	value = max(0, min(194, value))
	for y in range(0, 200):
		if last > value:
			if y < value or y > last:
				image.set_pixel(499, y, Color.WHITE)
		else:
			if y < last or y > value:
				image.set_pixel(499, y, Color.WHITE)
	set_display(image)
	print(temperature, ' ', rainy_number)
	print(history[0] - value)

func _on_timer_timeout() -> void:
	weather_state()

var instability: int
var temperature: float = 10
var big_delta: float = 0

func weather_state():
	var difference = history[0] - value
	if difference > 40 and temperature < 35:
		temperature += (difference / 5000.0)
	if difference < -40 and temperature > -2:
		temperature -= (-difference / 5000.0)
	
	# Temperature getting too low
	if temperature < 0:
		rainy_number += 3
	elif temperature < 5:
		rainy_number += 1
	else:
		rainy_number -= 1
	
	# Temperature getting too high
	if temperature > 32:
		rainy_number -= 3
		instability = 10
	elif temperature > 26:
		rainy_number -= 1
		instability = 5
	else:
		rainy_number += 1
		instability = 3
	
	if rainy_number < 20:
		rainy_number = 25
	if rainy_number > 80:
		rainy_number = 75
