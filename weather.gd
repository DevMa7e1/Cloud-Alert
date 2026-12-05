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
	$"../WeatherDisplay/display".texture = ImageTexture.create_from_image(full)
	$"../WeatherDisplay/Label3".text = str(roundf(temperature*10)/10.0) + ' °C'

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

var bias_up: int = 5
var bias_down: int = 5

func update_display() -> void:
	bias_up = min(20, max(1, bias_up))
	bias_down = min(20, max(1, bias_down))
	if value > 180:
		bias_up -= 1
		bias_down += 1
	elif value < 14:
		bias_up += 1
		bias_down -= 1
	image = image.get_region(Rect2(1, 0, 500, 200))
	image.crop(500, 200)
	var last = value;
	value += randi_range(-bias_down, bias_up)
	if value > 180:
		bias_up -= 1
		bias_down += 1
	elif value < 14:
		bias_up += 1
		bias_down -= 1
	else:
		bias_up = min(5, min(bias_down, bias_up)+1)
		bias_down = bias_up
	value = max(0, min(199, value))
	write_down(value)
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
var humidity: float = 0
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
		if not raining:
			temperature += (growth / 23.0 / temperature * 4)
		else:
			temperature += (growth / 46.0)
	if growth < -0.01 and temperature > 1:
		temperature -= (-growth / 23.0)
	if not raining:
		humidity += temperature / 10.0
	else:
		humidity -= randf_range(humidity/400.0+0.25, humidity/200.0+0.5)
	
	if temperature < 12 and humidity > 750 and not raining:
		raining = true
	if raining and humidity < 0:
		raining = false
		humidity = 0
	
	if temperature > 12 and not $"../SunnyScreen".sunny:
		$"../SunnyScreen".go_sunny()
	if temperature < 12 and $"../SunnyScreen".sunny:
		$"../SunnyScreen".go_cloudy()
	
	if humidity > 3000:
		bias_down = int(bias_up*1.4)
	elif humidity > 1200:
		bias_down = int(bias_up*1.2)
	
	if temperature > 30:
		bias_down = int(bias_up*1.4)
	elif temperature > 24:
		bias_down = int(bias_up*1.2)
	
	if temperature < 5:
		bias_up = int(bias_down*1.4)
	elif temperature < 10:
		bias_up = int(bias_down*1.2)
	
	if value > 160 and temperature < 13:
		temperature += value / 20000.0
