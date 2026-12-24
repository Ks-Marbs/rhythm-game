extends Button
var on = false
func _pressed() -> void:
	$ColorRect.visible = true
	on = true
	Global.cred = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if on: $ColorRect/RichTextLabel.position.y -= 5
	else: $ColorRect.visible=false; $ColorRect/RichTextLabel.position.y = 1500
	if $ColorRect/RichTextLabel.position.y < -4000:
		on = false
		Global.cred = false
	pass
