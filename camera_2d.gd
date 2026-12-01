extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var text_opener = FileAccess.open("res://levels/bap.txt",FileAccess.READ).get_as_text().replace("0,note_on,", "").strip_edges().split("\n")
	var array = []
	for line in text_opener:
		var line_array = line.split(",")
		match line_array[1]:
			"Note":
				array.append(["note type", p[4], 0])
	pass
