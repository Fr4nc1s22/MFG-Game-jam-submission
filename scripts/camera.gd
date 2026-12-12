extends Camera2D

@export var car: CharacterBody2D
@onready var ps: CanvasLayer = $pause
@onready var timer: Timer = $Timer
@onready var ds: CanvasLayer = $CanvasLayer

var leaving=false
var yshake=0
var xshake=0
var camzoom=1.0
var curxz=zoom.x
var curyz=zoom.y
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index=100
	position.x=car.position.x
	position.y=car.position.y
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var pause=Input.is_action_just_pressed("pause")
	var x = bool(randi()%2)
	var paused=get_tree().paused
	position.x=lerp(position.x,car.position.x,0.1)+xshake
	position.y=lerp(position.y,car.position.y,0.1)+yshake-5
	if position.x+700<0:
		position.x=-700
	
	if pause:
		get_tree().paused=!get_tree().paused
	
	if get_tree().paused:
		ps.offset.y=lerp(ps.offset.y,0.0,0.1)
	else:
		ps.offset.y=lerp(ps.offset.y,-650.0,0.1)
	
	if x:
		xshake=car.shakemag
	else:
		xshake=-car.shakemag
	
	x = bool(randi()%2)
	
	if x:
		yshake=car.shakemag
	else:
		yshake=-car.shakemag
		
	if car.boosting:
		camzoom=lerp(camzoom,0.9,0.1)
	else:
		camzoom=lerp(camzoom,1.0,0.1)
	zoom.x=camzoom*curxz
	zoom.y=camzoom*curyz
	
	
	if leaving:
		var size=get_viewport_rect().size
		ds.offset.y=lerp(ds.offset.y,size.y+20,0.1)
	
	pass


func _on_resume_pressed() -> void:
	get_tree().paused=false
	pass # Replace with function body.


func _on_exit_to_menu_pressed() -> void:
	leaving=true
	timer.start()
	
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Menu/main_menu.tscn")
	pass # Replace with function body.


func _on_retry_pressed() -> void:
	get_tree().paused=false
	get_tree().reload_current_scene()
	
	pass # Replace with function body.
