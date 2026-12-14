extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HSlider.value = Global.vol
	$HSlider2.value = Global.hvol
	$HSlider3.value = Global.op
	$HSlider5.value = Global.bop
	$HSlider6.value = Global.sat
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$f.self_modulate = Global.fcolor
	$j.self_modulate = Global.jcolor
	if $HSlider6.value_changed:
		Global.sat = $HSlider6.value
		Global.fcolor.s = Global.sat
		Global.vcolor.s = Global.sat
		Global.ncolor.s = Global.sat
		Global.jcolor.s = Global.sat
		Global.fcolo.s = Global.sat
		Global.vcolo.s = Global.sat
		Global.ncolo.s = Global.sat
		Global.jcolo.s = Global.sat
		
		Global.sco8.s = Global.sat
		Global.dco8.s = Global.sat
		Global.fco8.s = Global.sat
		Global.vco8.s = Global.sat
		Global.nco8.s = Global.sat
		Global.jco8.s = Global.sat
		Global.kco8.s = Global.sat
		Global.lco8.s = Global.sat
		Global.sc8.s = Global.sat
		Global.dc8.s = Global.sat
		Global.fc8.s = Global.sat
		Global.vc8.s = Global.sat
		Global.nc8.s = Global.sat
		Global.jc8.s = Global.sat
		Global.kc8.s = Global.sat
		Global.lc8.s = Global.sat

	Global.vol=$HSlider.value
	Global.hvol = $HSlider2.value 
	Global.op = $HSlider3.value
	Global.bop = $HSlider5.value
	if visible and Input.is_action_just_pressed("f"):
		Global.plays = 0
		Global.paused = false
		Global.level_notes = Array(str_to_var(FileAccess.open("res://levels/"+Global.level_list[Global.selected][3]+"/"+Global.level_list[Global.selected][3]+str(Global.hardness)+".txt",FileAccess.READ).get_as_text().replace("\n", "")))
		Global.bpm = Global.level_notes[0][0]
		Global.song = Global.level_notes[0][1]
		Global.offset = Global.level_notes[0][2]
		Global.video = Global.level_notes[0][3]
		Global.ro = Global.level_notes[0][4]
		Global.rs = Global.level_notes[0][5]
		Global.po[0] = Global.level_notes[0][6]
		Global.po[1] = Global.level_notes[0][7]
		Global.pos[0] = Global.level_notes[0][8]
		Global.pos[1] = Global.level_notes[0][9]
		Global.zo[0] = Global.level_notes[0][10]
		Global.zo[1] = Global.level_notes[0][11]
		Global.sc[0] = Global.level_notes[0][12]
		Global.sc[1] = Global.level_notes[0][13]
		Global.negate = 0
		Global.pix = 72000.0
		Global.score = 0
		Global.max_score = 0
		Global.glitch = 0
		Global.ms = FileAccess.open("res://levels/"+Global.level_list[Global.selected][3]+"/score"+str(Global.hardness)+".txt",FileAccess.READ).get_as_text()
		get_tree().change_scene_to_file(get_parent().get_parent().scene_file_path)
		
	if visible and Input.is_action_just_pressed("j"):
		Global.paused = false
		Global.pop = 0
		Global.selected = -1
		Global.score = 0
		Global.max_score = 0
		Global.pos = Vector2.ZERO
		Global.po = Vector2.ZERO
		Global.zo = Vector2.ZERO
		Global.sc = Vector2.ONE
		Global.ro = 0.0
		Global.rs = 0.0
		Global.negate = 0
		Global.pix = 72000.0
		Global.glitch = 0
		Global.ms = FileAccess.open("res://levels/"+Global.level_list[Global.selected][3]+"/score"+str(Global.hardness)+".txt",FileAccess.READ).get_as_text()
		get_tree().change_scene_to_file("res://menu.tscn")
	pass
