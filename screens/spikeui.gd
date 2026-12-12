extends NinePatchRect
var offset=0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	offset+=1*sign(position.y)
	
	
	offset_transform_position.y=cos(offset_transform_rotation)*(int(offset)%96)
	offset_transform_position.x=-sin(offset_transform_rotation)*(int(offset)%96)
	pass
