extends CanvasLayer
var retract=false
@onready var life: Timer = $life

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !retract:
		offset.x=lerp(offset.x,0.0,0.1)
		Global.controls=false
	else:
		offset.x=lerp(offset.x,-1200.0,0.1)
		
	pass


func _on_life_timeout() -> void:
	retract=true
	Global.controls=true
	pass # Replace with function body.
