extends AnimatedSprite2D

func _ready() -> void:
	self.play('rain')
	if self.visible:
		self.animation_finished.connect(remove_self)
	
func remove_self() -> void:
	self.hide()
	$"..".droplets -= 1
	self.queue_free()
