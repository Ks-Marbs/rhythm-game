extends ColorRect
var caught:= false
var hold_time:= 0
var beat:= 5.0
var sco := 0.0
var held:= false
var blo:=0.0
var t1:= 0.25
var t2:= 0.5
var cot := 0
var ang := PI/2.0
var speed := 1.0
var a:=0
var g:= 1.0
var l := Vector2.ZERO
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	g = Global.speed2 * speed
	if g > 2.5:
		g = 2.5
	if g < 1:
		g = 1
	Global.max_score += 5.0
	blo = (beat+(Global.offset/get_parent().bar_size))*speed* Global.speed2
	for m in range(hold_time*speed/5.0):
		var i = ColorRect.new()
		i.set_script(load("res://held.gd"))
		i.size = size+Vector2(2,0)
		i.self_modulate = Color(1.0, 1.0, 1.0, 0.7)
		i.position = Vector2(-m-1,-m-1)
		i.z_index = -1
		i.b = m*5
		Global.max_score+=2.5
		add_child(i)
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	size = Vector2(  lerpf(get_parent().start_size,get_parent().end_size,   ((blo-Global.plays*(Global.bpm/60.0)* Global.speed2 * speed)*get_parent().bar_size/get_parent().length) )   ,3)
	l = (Vector2(-size[0]/2.0,-((blo-Global.plays*(Global.bpm/60.0)* Global.speed2 * speed)*get_parent().bar_size)))
	position = (l-Vector2(0,12.5)).rotated(rotation)+Vector2(0,12.5)
	if (blo-Global.plays*(Global.bpm/60.0)* Global.speed2 * speed) < t1:
		rotation = 0
	elif (blo-Global.plays*(Global.bpm/60.0)* Global.speed2 * speed) > t2:
		rotation = ang
	else:
		rotation = lerp(0.0,ang,((blo-Global.plays*(Global.bpm/60.0)* Global.speed2 * speed)-t1)/(t2-t1))
	
	
	if l.y > 3*int(Global.speed*4*g)+hold_time*get_parent().bar_size+5:
		queue_free()
	if int(l.y) in range(-3*int(Global.speed*4*g),3*int(Global.speed*4*g)) and not caught and not Global.paused:
		if Input.is_action_just_pressed(str(self.get_parent().name)[0]+Global.lt):
			held = true
			caught = true
			if int(l.y) in range(-int(Global.speed*4*g),int(Global.speed*4*g)):
				sco = 5.0
				self.get_parent().get_parent().get_parent().emit_signal("bap",2,self.get_parent().name)
				a=2
				self_modulate += Color(0.47, 0.47, 0.47, 1.0)
				self.get_parent().get_parent().get_child(0).play()
				self_modulate -= Color(0.47, 0.47, 0.47, 1.0)
			else:
				sco = 4.0
				self_modulate += Color(0.23, 0.23, 0.23, 1.0)
				if int(l.y) < 0:
					self.get_parent().get_parent().get_parent().emit_signal("bap",1,self.get_parent().name)
					a=1
				else:
					self.get_parent().get_parent().get_parent().emit_signal("bap",3,self.get_parent().name)
					a=3
				self.get_parent().get_parent().get_child(0).play()
				self_modulate -= Color(0.23, 0.23, 0.23, 1.0)
			Global.score += sco
	if l.y > 3*int(Global.speed*4) and not caught:
		modulate = Color(0,0,0,0.2)
		self.get_parent().get_parent().get_parent().emit_signal("bap",0,self.get_parent().name)
		caught = true
	if not Input.is_action_pressed(str(self.get_parent().name)[0]+Global.lt) and held:
		held = false
	pass
