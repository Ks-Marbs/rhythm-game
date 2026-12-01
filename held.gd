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
	if b % int(get_parent().get_parent().bar_size)/2 == 0 and self.get_parent().cot != 100 and self.get_parent().held and\
	position[0]+self.get_parent().position[0] > self.get_parent().cot and !on:
		on = true
		Global.score += self.get_parent().sco
		if b % int(get_parent().get_parent().bar_size) == 0:
			self.get_parent().get_parent().get_parent().get_parent().emit_signal("bap",self.get_parent().a,self.get_parent().get_parent().name)
	if !self.get_parent().held and self.get_parent().caught and !n:
		self_modulate=Color(0.0, 0.0, 0.0, 0.4)
	if size.x < 2:
		n = true
	if n:
		modulate = Color(0,0,0,0)
	pass
