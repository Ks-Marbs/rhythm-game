extends ColorRect
var place := 1
var on = false
var b := 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = Vector2(-size[0]/2+get_parent().size[0]/2,-b)
	size = Vector2(lerpf(get_parent().get_parent().start_size,get_parent().get_parent().end_size,   ((get_parent().blo+b/get_parent().get_parent().bar_size-Global.plays*(Global.bpm/60.0))*get_parent().get_parent().bar_size/get_parent().get_parent().length) )   ,3)
	pass
