extends Node2D
var t:= 0.0
signal lod
signal bap(L,P)
# Called when the node enters the scene tree for the first time.
func beep(v,a,b,c):
	v.scale = Vector2.ONE/$Camera2D.zoom*c
	v.position = Vector2((-360.0+4.0*a)/$Camera2D.zoom[0],(-360.0+4.0*b)/$Camera2D.zoom[1])

func w():
	Global.paused = not Global.paused
	if Global.paused:
		$Camera2D/VideoStreamPlayer.set_paused(true)
	else:
		$Camera2D/VideoStreamPlayer.set_stream_position(Global.plays)
		$Camera2D/VideoStreamPlayer.set_paused(false)
func _ready():
	$Sprite2D/f.start_size = 25.0
	$Sprite2D/f.end_size = 327.0
	$Sprite2D/f.length = 150.0
	$Sprite2D/f.bar_size = 25.0
	$Sprite2D/v.start_size = 25.0
	$Sprite2D/v.end_size = 327.0
	$Sprite2D/v.length = 150.0
	$Sprite2D/v.bar_size = 25.0
	$Sprite2D/n.start_size = 25.0
	$Sprite2D/n.end_size = 327.0
	$Sprite2D/n.length = 150.0
	$Sprite2D/n.bar_size = 25.0
	$Sprite2D/j.start_size = 25.0
	$Sprite2D/j.end_size = 327.0
	$Sprite2D/j.length = 150.0
	$Sprite2D/j.bar_size = 25.0
	load_()

func load_():
	$Camera2D/VideoStreamPlayer.speed_scale = Global.speed
	$Camera2D/VideoStreamPlayer.stream = load(Global.video)
	for k in Global.level_notes:
		match k.pop_front():
			"f":
				$Sprite2D/f.notes.append(k)
			"v":
				$Sprite2D/v.notes.append(k)
			"n":
				$Sprite2D/n.notes.append(k)
			"j":
				$Sprite2D/j.notes.append(k)
			"w":
				$Sprite2D/w.notes.append(k)
			"c":
				$Sprite2D/c.notes.append(k)
	emit_signal("lod")
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Camera2D/VideoStreamPlayer.modulate.a = Global.op
	$Sprite2D.modulate.a = Global.bop
	var effect = AudioServer.get_bus_effect(AudioServer.get_bus_index("Master"), 0)
	effect.set_pitch_scale(1/Global.speed)
	get_window().size = Global.ws * Global.siz
	get_window().position=Global.wp+Vector2(DisplayServer.screen_get_size()/2.0 - get_window().size/2.0)
	Global.plays = $Camera2D/VideoStreamPlayer.get_stream_position()
	$Camera2D/set.visible = Global.paused
	beep($Camera2D/score,20,15,1)
	beep($Camera2D/Glitch,0,0,3)
	beep($Camera2D/Negate,0,0,3)
	beep($Camera2D/Graey,0,0,3)
	beep($Camera2D/Pixel,0,0,3)
	beep($Camera2D/Node2D,85.7,85.75,1)
	beep($Camera2D/Pause,150,20,0.75)
	beep($Camera2D/fb,59,160,0.75)
	beep($Camera2D/vb,78,160,0.75)
	beep($Camera2D/nb,97,160,0.75)
	beep($Camera2D/jb,116,160,0.75)
	beep($Camera2D/set,86,86,1)
	Global.plays = $Camera2D/VideoStreamPlayer.get_stream_position()
	$Camera2D/VideoStreamPlayer.scale = Vector2.ONE / $Camera2D.zoom
	$Camera2D/VideoStreamPlayer.position = (Vector2.ONE*-360.0) / $Camera2D.zoom
	$Camera2D/VideoStreamPlayer.volume = Global.vol/8.0
	$Sprite2D/hit.volume_linear = Global.hvol/15.0
	if Global.rady == 5:
		$Camera2D/VideoStreamPlayer.play()
		Global.rady = 0
	$Camera2D/score.text = ("Score: %07d") % int(Global.score*1000000/Global.max_score)
	$Sprite2D/f.modulate = Global.fcolor
	$Sprite2D/v.modulate = Global.vcolor
	$Sprite2D/n.modulate = Global.ncolor
	$Sprite2D/j.modulate = Global.jcolor
	$Camera2D/Glitch/Glitch.modulate.a = Global.glitch
	$Camera2D/Negate/Negate.modulate.a = Global.negate
	$Camera2D/Graey/Graey.color.a = Global.graey
	$Camera2D/Pixel/Pixel.color.a = Global.pix/50000.0
	$Camera2D/fb.self_modulate = Global.fcolor
	$Camera2D/vb.self_modulate = Global.vcolor
	$Camera2D/nb.self_modulate = Global.ncolor
	$Camera2D/jb.self_modulate = Global.jcolor
	if Input.is_action_pressed("f"):
		Global.fcolo = Color.from_hsv(0.0,Global.sat*0.3, 0.993, 1.0)
		$Sprite2D/f.get_child(0).self_modulate = Global.fcolo
	else:
		Global.fcolo = Color.from_hsv(0.0, Global.sat, 0.488, 1.0)
		$Sprite2D/f.get_child(0).self_modulate = Global.fcolo
	if Input.is_action_pressed("v"):
		Global.vcolo = Color.from_hsv(0.117, Global.sat*0.3, 0.993, 1.0)
		$Sprite2D/v.get_child(0).self_modulate = Global.vcolo
	else:
		Global.vcolo = Color.from_hsv(0.117, Global.sat, 0.54, 1.0)
		$Sprite2D/v.get_child(0).self_modulate = Global.vcolo
	if Input.is_action_pressed("n"):
		Global.ncolo = Color.from_hsv(0.455, Global.sat*0.3, 0.993, 1.0)
		$Sprite2D/n.get_child(0).self_modulate = Global.ncolo
	else:
		Global.ncolo = Color.from_hsv(0.455, Global.sat, 0.354, 1.0)
		$Sprite2D/n.get_child(0).self_modulate = Global.ncolo
	if Input.is_action_pressed("j"):
		Global.jcolo = Color.from_hsv(0.631, Global.sat*0.3, 0.993, 1.0)
		$Sprite2D/j.get_child(0).self_modulate = Global.jcolo
	else:
		Global.jcolo = Color.from_hsv(0.631, Global.sat, 0.49, 1.0)
		$Sprite2D/j.get_child(0).self_modulate = Global.jcolo
	if Input.is_action_just_pressed("p"):
		w()
	Global.plays = $Camera2D/VideoStreamPlayer.get_stream_position()
	$Sprite2D.position = Global.pos 
	$Sprite2D.rotation = Global.rs
	$Sprite2D.scale = Global.sc
	$Camera2D.rotation = Global.ro
	$Camera2D.zoom = Global.zo
	$Camera2D.position= Global.po + Global.of
	pass
