extends Panel
var unlocked := true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not Global.u8 and str(name) == "8":
		unlocked = false
	if not unlocked:
		self_modulate = Color(0,0,0,1)
		z_index = 99
		$Sprite2D.visible = true
	else:
		self_modulate = Color(1.0, 1.0, 1.0, 1.0)
		z_index = -10
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if unlocked and get_local_mouse_position().x < size.x and get_local_mouse_position().y < size.y and get_local_mouse_position().x > 0 and get_local_mouse_position().y > 0:
		get_parent().k = int(str(name))
	if get_parent().k == int(str(name)):
		self_modulate.a = 0.8
	else:
		self_modulate.a = 0.4
	pass
