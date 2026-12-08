extends CharacterBody2D
var gravity=10
var walkrange=100.0
var target=position.x
var moving=false
@onready var walkcooldown: Timer = $walkcooldown


func _ready() -> void:
	walkcooldown.start()
	
	pass
func _physics_process(delta: float) -> void:
	
	
	if walkcooldown.time_left==0:
		if round(position.x)==round(target):
			walkcooldown.start
			moving=false
		if !moving:
			target=randf()*walkrange+1.0
			moving=true
	
	
	
	position.x=lerp(position.x,target,0.1)
	velocity.y+=gravity
	move_and_slide()
