extends Container
const BITFONT = preload("uid://d34pha08esk1l")
var thrustpos=Vector2(-40,20)
@onready var bar: TextureProgressBar = $Control/TextureProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	queue_redraw()
	pass

func _draw() -> void:
	bar.value=Global.thrust
	draw_string(BITFONT,thrustpos,str(int(Global.thrust)),HORIZONTAL_ALIGNMENT_CENTER)
	pass
