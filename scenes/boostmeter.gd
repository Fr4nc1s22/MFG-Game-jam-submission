extends Container
const BITFONT = preload("uid://d34pha08esk1l")
var thrustpos=Vector2(-50,60)
@onready var crank: Sprite2D = $Control/crank


var minangle=-35
var maxangle=190
var difference=abs(minangle)+maxangle
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var target=deg_to_rad(difference*(Global.thrust/Global.maxthrust)+minangle)
	crank.rotation=lerp(crank.rotation,target,0.1)
	
		
	queue_redraw()
	pass

func _draw() -> void:
	
	pass
