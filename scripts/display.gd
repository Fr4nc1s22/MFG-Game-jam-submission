extends Container
const BITFONT = preload("uid://d34pha08esk1l")
var Tcashpos=Vector2(10.0,20.0)
var cash=Global.cash
var inc=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	cash=Global.cash
	inc+=0.05
	
	queue_redraw()
	
	pass

func _draw() -> void:
	var text=str(cash)
	var tcolor=Color("7bca65")
	
	for i in range(text.length()):
		var char=text[i]
		var offset=sin(inc-i)*4.0
		var offsetx=18*i
		draw_set_transform(Vector2(Tcashpos.x+offsetx,Tcashpos.y+offset))
		draw_string(BITFONT,Tcashpos,char,HORIZONTAL_ALIGNMENT_LEFT,0,16,tcolor)
		
	
	pass
