extends ColorRect
var place := 1
var on = false
var b := 0
var n := false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	size = Vector2(lerpf(get_parent().get_parent().start_size,get_parent().get_parent().end_size,   ((get_parent().blo+b/get_parent().get_parent().bar_size-Global.plays*(Global.bpm/60.0))*get_parent().get_parent().bar_size/get_parent().get_parent().length) )   ,5.0)
	position = Vector2((-size[0]+get_parent().size[0])/2.0,-b)
	if size.x < get_parent().get_parent().start_size-12:
		n = true
	if n:
		modulate = Color(0,0,0,0)
		if !on:
			Global.score+=2.5
			queue_free()
	if Input.is_action_pressed(str(self.get_parent().get_parent().name)[0]+Global.lt) and size.x < get_parent().get_parent().start_size*2:
		on = true
	pass
