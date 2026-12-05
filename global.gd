extends Node

var carrot_seeds = 4
var carrots: Dictionary[StaticBody2D, Carrot] = {}

class Carrot:
	var wetness: float = 0
	var energy: float = 0
	var growth: int = 0
	var parent: StaticBody2D
	
	func _init(_parent) -> void:
		self.parent = _parent

var tx_dirt = preload("res://assets/placeholder-dirt.png")
var tx_dirt_with_carrot = preload("res://assets/placeholder-dirt-with-carrot.png")
