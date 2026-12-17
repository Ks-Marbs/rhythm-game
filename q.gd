extends Sprite2D
var a:=0
var l := 8
var num:=0
var x:=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func b():
	match str(self.name):
		"f":
			a = (Global.ke[0] - 33)*100
			num = 0
			l = 4
		"v":
			a = (Global.ke[1] - 33)*100
			num = 1
			l = 4
		"n":
			a = (Global.ke[2] - 33)*100
			num = 2
			l = 4
		"j":
			a = (Global.ke[3] - 33)*100
			num = 3
			l = 4
		"p":
			a = (Global.ke[4] - 33)*100
			num = 4
			l = 4
		"s8":
			a = (Global.ke[5] - 33)*100
			num = 5
		"d8":
			a = (Global.ke[6] - 33)*100
			num = 6
		"f8":
			a = (Global.ke[7] - 33)*100
			num = 7
		"v8":
			a = (Global.ke[8] - 33)*100
			num = 8
		"n8":
			a = (Global.ke[9] - 33)*100
			num = 9
		"j8":
			a = (Global.ke[10] - 33)*100
			num = 10
		"k8":
			a = (Global.ke[11] - 33)*100
			num = 11
		"l8":
			a = (Global.ke[12] - 33)*100
			num = 12
	FileAccess.open("res://keys.txt",FileAccess.WRITE).store_string(str(Global.ke))
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	if get_parent().m == 0:
		b()
	if Input.is_action_just_released(str(self.name)) and not x and get_parent().k == l:
		if get_parent().m == 2:
			var e = true
			for k in Global.ke:
				if k == 105: e = false
			if e:
				InputMap.action_erase_events(str(self.name))
				x = true
				Global.ke[num] = 105
				a = (Global.ke[num] - 33)*100
				region_rect = Rect2(a,100,100,100)
	else:
		region_rect = Rect2(a,0,100,100)
	pass # Replace with function body.
	
func _unhandled_key_input(event: InputEvent) -> void:
	if x and event is InputEventKey and get_parent().k == l:
		if event.keycode > 32 and event.keycode < 91:
			Global.ke[num] = event.keycode
			var f = InputEventKey.new()
			f.keycode = Global.ke[num]
			InputMap.action_add_event(str(self.name), event)
			a = (Global.ke[num] - 33)*100
			region_rect = Rect2(a,100,100,100)
			x = false
			b()
		elif event.keycode > KEY_LEFT-1 and event.keycode < KEY_DOWN + 1:
			Global.ke[num] = event.keycode
			var f = InputEventKey.new()
			f.keycode = Global.ke[num]
			InputMap.action_add_event(str(self.name), event)
			a = (Global.ke[num] - int(KEY_LEFT)+58)*100
			region_rect = Rect2(a,100,100,100)
			x = false
			b()
