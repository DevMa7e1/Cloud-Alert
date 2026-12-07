extends Node

var carrot_seeds = 4
var carrots: Dictionary[StaticBody2D, Carrot] = {}

class Carrot:
	var wetness: float = 0
	var energy: float = 0
	var growth: int = 0
	var health: float = 100
	var multiplier: float = 1
	var parent: StaticBody2D
	
	func _init(_parent) -> void:
		self.parent = _parent
		self.multiplier = randf_range(0.8, 1.4)

var tx_dirt = preload("res://assets/dirt.png")
var tx_dirt_carrot1 = preload("res://assets/dirt-carrot1.png")
var tx_dirt_carrot2 = preload("res://assets/dirt-carrot2.png")
var tx_dirt_carrot3 = preload("res://assets/dirt-carrot3.png")
var tx_dirt_carrot4 = preload("res://assets/dirt-carrot4.png")
