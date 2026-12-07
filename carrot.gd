extends Sprite2D

var inside = false
var og_parent

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent().name == 'Cursor':
		inside = true;

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.get_parent().name == 'Cursor':
		inside = false;

func _process(_delta):
	if inside and visible and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		self.position = $'../Cursor'.position + Vector2(-24, 0)

func _ready() -> void:
	self.scale = Vector2(2, 2)
