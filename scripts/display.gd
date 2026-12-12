extends Container
const BITFONT = preload("uid://d34pha08esk1l")
var Tcashpos=Vector2(65.0,30.0)
var Ttimerpos=Vector2(70,15.0)
var hpos=Vector2(60.0,45.0)
var cash=Global.cash
var inc=0
var time=0
var mintime=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time+=delta
	
	cash=Global.cash
	inc+=0.05
	
	queue_redraw()
	
	pass

func _draw() -> void:
	
	var miltime=(int(time*100.0))%100
	var timetextmil=str(int(miltime))
	var sectime=(int(time))%60
	mintime=int((int(time)/60))
	
	

	for i in 5:
		var char=[str(mintime).pad_zeros(2),":",str(sectime).pad_zeros(2),":",str(timetextmil)]
		var offset=sin(inc-i)*1.0
		var offsetx=40*i
		if char[i-1]==":":
			offsetx-=30
		elif i==3:
			offsetx-=30
		if i==4:
			offsetx-=30
		draw_set_transform(Vector2(Ttimerpos.x+offsetx,Ttimerpos.y+offset))
		draw_string(BITFONT,Ttimerpos,str(char[i]),HORIZONTAL_ALIGNMENT_LEFT,0,16)
	
	
	
	
	var text="$"+str(cash)
	var tcolor=Color("7bca65")
	
	for i in range(text.length()):
		var char=text[i]
		var offset=sin(inc-i)*1.0
		var offsetx=18*i
		draw_set_transform(Vector2(Tcashpos.x+offsetx,Tcashpos.y+offset))
		draw_string(BITFONT,Tcashpos,char,HORIZONTAL_ALIGNMENT_LEFT,0,16,tcolor)
	
	for i in Global.hp:
		var offset=sin(inc-i)*1.0
		var offsetx=32*i
		hpos=Vector2(20+offsetx,50.0+offset)
		if Global.hp!=0:
			draw_texture(preload("res://assets/heart.png"),hpos)
	
	pass
