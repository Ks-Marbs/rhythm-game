extends Node2D

var m := 0
var k := 4
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.ke = Array(str_to_var(FileAccess.open("res://keys.txt",FileAccess.READ).get_as_text()))
	Global.siz = Global.ke[14]
	print(Global.siz)
	match Global.siz:
		720.0:
			$OptionButton.select(0)
		480.0:
			$OptionButton.select(1)
		360.0:
			$OptionButton.select(2)
		576.0:
			$OptionButton.select(3)
	print($OptionButton.get_selected_id())
	$f.self_modulate = Global.fcolor
	$v.self_modulate = Global.vcolor
	$n.self_modulate = Global.ncolor
	$j.self_modulate = Global.jcolor
	$HSlider.value = Global.vol
	$HSlider2.value = Global.hvol
	$HSlider3.value = Global.speed
	$HSlider5.value = Global.speed2
	$HSlider4.value = Global.graey
	$CheckBox.button_pressed = Global.dis
	InputMap.action_erase_events("f")
	InputMap.action_erase_events("v")
	InputMap.action_erase_events("n")
	InputMap.action_erase_events("j")
	var f = InputEventKey.new()
	f.keycode = Global.ke[0]
	InputMap.action_add_event("f", f)
	var v = InputEventKey.new()
	v.keycode = Global.ke[1]
	InputMap.action_add_event("v", v)
	var n = InputEventKey.new()
	n.keycode = Global.ke[2]
	InputMap.action_add_event("n", n)
	var j = InputEventKey.new()
	j.keycode = Global.ke[3]
	InputMap.action_add_event("j", j)
	FileAccess.open("res://keys.txt",FileAccess.WRITE).store_string(str(Global.ke))

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Global.vol=$HSlider.value
	Global.hvol = $HSlider2.value 
	Global.speed = $HSlider3.value
	Global.speed2 = $HSlider5.value
	Global.graey = $HSlider4.value
	$RichTextLabel5.text = "Speed: x"+str(Global.speed)+"       Notes: x"+str(Global.speed2)
	if m == 1:
		if position.x > -1000:
			position.x += (-1050-position.x)/6
		else:
			m = 2
	if m == 3:
		if position.x < 0:
			position.x += (50-position.x)/6
		else:
			m = 0
	pass


func _on_check_box_toggled(toggled_on: bool) -> void:
	Global.dis = toggled_on
	pass # Replace with function body.



func _on_button_pressed() -> void:
	if m%2 == 0: m+=1
	pass # Replace with function body.


func _on_button_3_pressed() -> void:
	Global.paused = !Global.paused
	pass # Replace with function body.


func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:
			Global.siz = 720
			Global.ke[14] = Global.siz
			FileAccess.open("res://keys.txt",FileAccess.WRITE).store_string(str(Global.ke))
		1:
			Global.siz = 480
			Global.ke[14] = Global.siz
			FileAccess.open("res://keys.txt",FileAccess.WRITE).store_string(str(Global.ke))
		2:
			Global.siz = 360
			Global.ke[14] = Global.siz
			FileAccess.open("res://keys.txt",FileAccess.WRITE).store_string(str(Global.ke))
		3:
			Global.siz = 576
			Global.ke[14] = Global.siz
			FileAccess.open("res://keys.txt",FileAccess.WRITE).store_string(str(Global.ke))
	pass # Replace with function body.
