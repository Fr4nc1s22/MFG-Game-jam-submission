extends Camera2D

@export var car: CharacterBody2D

var yshake=0
var xshake=0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index=100
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	var x = bool(randi()%2)
	position.x=lerp(position.x,car.position.x,0.1)+xshake
	position.y=lerp(position.y,car.position.y,0.1)+yshake
	
	if x:
		xshake=car.shakemag
	else:
		xshake=-car.shakemag
	
	x = bool(randi()%2)
	
	if x:
		yshake=car.shakemag
	else:
		yshake=-car.shakemag
		
	#zoom.x=car.camzoom
	#zoom.y=car.camzoom
	


	pass
