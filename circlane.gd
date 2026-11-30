extends Node2D
var start_size := 50
var bar_size := 50
var notes:= []
var r := 475.0

func _draw() -> void:
	for i in range(9):
		draw_circle(Vector2.ZERO,start_size+i*bar_size,Global.sc8/1.5,false,2)
	draw_circle(Vector2.ZERO,start_size,Global.sc8,true)
	for note in notes:
		match int(note[1]):
			0:
				var blo = note[0]
				var m = ((blo-Global.plays*(Global.bpm/60.0)))
				if m>0:
					draw_circle(Vector2.ZERO,m*bar_size+start_size,Global.sc8,false,3)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
	pass


func _on_node_2d_lod() -> void:
	Global.rady += 1
	pass # Replace with function body.
