extends Node2D

var image: Image
var value: int
var rainy_number: float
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
			image.set_pixel(x, 199-y, Color.BLACK)
	set_display(image)

func update_display() -> void:
	image = image.get_region(Rect2(1, 0, 500, 200))
	image.crop(500, 200)
	var last = value;
	if randi_range(0, 100) < int(rainy_number):
		value -= randi_range(1, instability)
	else:
		value += randi_range(1, instability)
	write_down(value)
	rainy_number += randi_range(-10, 10)
	if value > 194:
		rainy_number += randi_range(1, 10)
		value -= randi_range(1, instability)
		if rainy_number > 80:
			rainy_number = 75
	elif value < 0:
		rainy_number -= randi_range(1, 10)
		value += randi_range(1, instability)
		if rainy_number < 20:
			rainy_number = 25
	value = max(0, min(194, value))
	for y in range(0, 200):
		if last > value:
			if y < value or y > last:
				image.set_pixel(499, 199-y, Color.WHITE)
		else:
			if y < last or y > value:
				image.set_pixel(499, 199-y, Color.WHITE)
	set_display(image)

func _on_timer_timeout() -> void:
	weather_state()

var instability: int
var temperature: float = 10
var humidity: int = 0
var raining: bool = false

func average_difference():
	var last = -1
	var avg = 0.0
	for i in history:
		if last == -1:
			last = i
		else:
			avg += i - last
			last = i
	avg /= 359.0
	return avg

func weather_state():
	var growth: float = average_difference()
	if growth > 0.01 and temperature < 35:
		temperature += (growth / 23.0)
	if growth < -0.01 and temperature > -2:
		temperature -= (-growth / 23.0)
	humidity += 1
	
	if temperature < 12 and humidity > 250 and not raining:
		raining = true
		humidity = 0
	if raining and humidity > 100:
		raining = false
		humidity = 0
	
	if temperature > 30:
		instability = 10
	elif temperature > 24:
		instability = 5
	else:
		instability = 3
