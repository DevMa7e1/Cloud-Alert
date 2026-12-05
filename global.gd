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

var tx_dirt = preload("res://assets/placeholder-dirt.png")
var tx_dirt_with_carrot = preload("res://assets/placeholder-dirt-with-carrot.png")
