extends ColorRect
var bub:=0
var bap:=""
var busy := false
var qa:=0.0
var ra:=0.0
var sa:=0.0
var ta:=0.0
# Called when the node enters the scene tree for the first time.
var midi := false

func load_level(boop:String):
	Global.level_notes = Array(str_to_var(FileAccess.open(boop,FileAccess.READ).get_as_text().replace("\n", "")))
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
	Global.plays = 0
	Global.ms = FileAccess.open("res://levels/"+Global.level_list[bub][3]+"/score"+str(Global.hardness)+".txt",FileAccess.READ).get_as_text()



func _ready() -> void:
	var s = FileAccess.open("res://levels/"+Global.level_list[bub][3]+"/score"+str(Global.hardness)+".txt",FileAccess.READ).get_as_text()
	$ColorRect/RichTextLabel.text = s
	if int(s) == 0:
		$ColorRect/Sprite2D.region_rect = Rect2(700,0,100,100)
	if int(s) in range(1,299999):
		$ColorRect/Sprite2D.region_rect = Rect2(600,0,100,100)
	if int(s) in range(300000,399999):
		$ColorRect/Sprite2D.region_rect = Rect2(500,0,100,100)
	if int(s) in range(400000,499999):
		$ColorRect/Sprite2D.region_rect = Rect2(400,0,100,100)
	if int(s) in range(500000,599999):
		$ColorRect/Sprite2D.region_rect = Rect2(300,0,100,100)
	if int(s) in range(600000,799999):
		$ColorRect/Sprite2D.region_rect = Rect2(200,0,100,100)
	if int(s) in range(800000,999999):
		$ColorRect/Sprite2D.region_rect = Rect2(100,0,100,100)
	if int(s) == 1000000:
		$ColorRect/Sprite2D.region_rect = Rect2(0,0,100,100)
	$RichTextLabel.text = bap
	$TextureRect.texture = Global.level_list[bub][2]
	$ColorRect/a1.value = 0
	$ColorRect/a2.value = 0
	$ColorRect/a3.value = 0
	$ColorRect/a4.value = 0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.cred: return
	$Sprite2D2.texture = load("res://images/"+str(Global.level_list[bub][12])+"k.png")
	$Sprite2D2.visible = false
	if Global.selected == -1:
		$ColorRect/a1.value = 0
		$ColorRect/a2.value = 0
		$ColorRect/a3.value = 0
		$ColorRect/a4.value = 0
		while $ColorRect.scale[1] > -0.1:
			$ColorRect.scale += Vector2(0,-abs(cos($ColorRect.scale[1]/2)/3))
			await get_tree().create_timer(delta).timeout
		if Global.pop - bub > 0.1 or Global.pop - bub < -0.2:
			position = Vector2((90)-((bub-Global.pop)*45.0),(-30)+(90.0*(bub-Global.pop)))
		else:
			$Sprite2D2.visible = true
			position = Vector2(-130-((bub-Global.pop)*45.0),(-30)+(90.0*(bub-Global.pop)))
			if Input.is_action_just_pressed("n") and !Global.paused:
				get_parent().get_child(1).play()
				Global.video = "res://levels/"+Global.level_list[bub][3]+"/"+Global.level_list[bub][3]+".ogv"
				get_parent().get_child(0).stream = load(Global.video)
				get_parent().get_child(0).play()
				Global.selected = bub
		busy = false
	elif Global.selected == bub:
		$Sprite2D2.visible = true
		position = Vector2(-130,(-30))
		$ColorRect/RichTextLabel3.text = "[color=#00ffff]"+str(int($ColorRect/a1.value*10.0)/10.0)+"\n[color=#ff00ff]"+str(int($ColorRect/a2.value*10.0)/10.0)+"\n[color=#ffff00]"+str(int($ColorRect/a3.value*10.0)/10.0)+"\n[color=#000000]"+str(int($ColorRect/a4.value*10.0)/10.0)
		if !busy:
			busy = true
			var k = int(Global.pop)+10
			while Global.pop < k:
				Global.pop += (k+0.5-Global.pop)/4
				await get_tree().create_timer(delta).timeout
			Global.pop = k
			Global.pop = float(int(Global.pop))
			position = Vector2(-130,(-30))
			while $ColorRect.scale[1] < 3:
				$ColorRect.scale += Vector2(0,cos($ColorRect.scale[1]/2)/1.75)
				await get_tree().create_timer(delta).timeout


		$ColorRect/a1.value = qa
		$ColorRect/a2.value = ra
		$ColorRect/a3.value = sa
		$ColorRect/a4.value = ta
				
		if Input.is_action_just_pressed("n") and !Global.paused and $ColorRect.scale[1] > 2.9:
			load_level("res://levels/"+Global.level_list[bub][3]+"/"+Global.level_list[bub][3]+str(Global.hardness)+".txt")
			if Global.level_list[bub][12] == 4:
				get_tree().change_scene_to_file("res://lvl_4.tscn")
				Global.lt = ""
			elif Global.level_list[bub][12] == 8:
				get_tree().change_scene_to_file("res://lvl_8.tscn")
				Global.lt = "8"
			else:
				get_tree().change_scene_to_file("res://lvl.tscn")
				Global.lt = ""
		if Input.is_action_just_pressed("f") and !Global.paused:
			Global.hardness = 0
			var s = FileAccess.open("res://levels/"+Global.level_list[bub][3]+"/score"+str(Global.hardness)+".txt",FileAccess.READ).get_as_text()
			$ColorRect/RichTextLabel.text = s
			if int(s) == 0:
				$ColorRect/Sprite2D.region_rect = Rect2(700,0,100,100)
			if int(s) in range(1,299999):
				$ColorRect/Sprite2D.region_rect = Rect2(600,0,100,100)
			if int(s) in range(300000,399999):
				$ColorRect/Sprite2D.region_rect = Rect2(500,0,100,100)
			if int(s) in range(400000,499999):
				$ColorRect/Sprite2D.region_rect = Rect2(400,0,100,100)
			if int(s) in range(500000,599999):
				$ColorRect/Sprite2D.region_rect = Rect2(300,0,100,100)
			if int(s) in range(600000,799999):
				$ColorRect/Sprite2D.region_rect = Rect2(200,0,100,100)
			if int(s) in range(800000,999999):
				$ColorRect/Sprite2D.region_rect = Rect2(100,0,100,100)
			if int(s) == 1000000:
				$ColorRect/Sprite2D.region_rect = Rect2(0,0,100,100)
			qa = Global.level_list[bub][4+Global.hardness*4]
			ra = Global.level_list[bub][5+Global.hardness*4]
			sa = Global.level_list[bub][6+Global.hardness*4]
			ta = Global.level_list[bub][7+Global.hardness*4]
		if Input.is_action_just_pressed("v") and !Global.paused:
			Global.hardness = 1
			var s = FileAccess.open("res://levels/"+Global.level_list[bub][3]+"/score"+str(Global.hardness)+".txt",FileAccess.READ).get_as_text()
			$ColorRect/RichTextLabel.text = s
			if int(s) == 0:
				$ColorRect/Sprite2D.region_rect = Rect2(700,0,100,100)
			if int(s) in range(1,299999):
				$ColorRect/Sprite2D.region_rect = Rect2(600,0,100,100)
			if int(s) in range(300000,399999):
				$ColorRect/Sprite2D.region_rect = Rect2(500,0,100,100)
			if int(s) in range(400000,499999):
				$ColorRect/Sprite2D.region_rect = Rect2(400,0,100,100)
			if int(s) in range(500000,599999):
				$ColorRect/Sprite2D.region_rect = Rect2(300,0,100,100)
			if int(s) in range(600000,799999):
				$ColorRect/Sprite2D.region_rect = Rect2(200,0,100,100)
			if int(s) in range(800000,999999):
				$ColorRect/Sprite2D.region_rect = Rect2(100,0,100,100)
			if int(s) == 1000000:
				$ColorRect/Sprite2D.region_rect = Rect2(0,0,100,100)
			qa = Global.level_list[bub][4+Global.hardness*4]
			ra = Global.level_list[bub][5+Global.hardness*4]
			sa = Global.level_list[bub][6+Global.hardness*4]
			ta = Global.level_list[bub][7+Global.hardness*4]
	else:
		position = Vector2(150-((bub-Global.pop)*45.0),position[1])
	pass
