extends CharacterBody2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@export var crate: Node2D
@onready var stun: Timer = $stun



var stuntime=0
var gravity=10
var acceleration=3
var maxspeed=400
var speed=0
var counterSpeedFactor=2
var friction=6
var spritex=1.0
var jumppower=300
var xspeed=0
var yspeed=0
var slopeangle=0
var savedspeed=0

var thrustfactor=2.0
var shakemag=0
var shakefade=0.1


func _ready() -> void:
	add_to_group("player")
	pass
func _physics_process(_delta: float) -> void:
	anim.play("idle")
	var dirx = Input.get_axis("left","right")
	var jump = Input.is_action_just_pressed("jump")
	var boost = Input.is_action_pressed("boost")
	
	#start of stun
	if stun.time_left==0:
		anim.scale.x=lerp(anim.scale.x,spritex,0.2)
		if dirx:
			spritex=dirx
			if abs(speed)<maxspeed*thrustfactor:
				if sign(speed)==dirx:
					speed+=acceleration*dirx*thrustfactor
				else:
					speed+=acceleration*dirx*counterSpeedFactor*thrustfactor
			else:
				speed-=friction*sign(speed)
		else:
			speed-=friction*sign(speed)
		if abs(speed)<acceleration:
			speed=0
		
		if jump and is_on_floor():
			velocity.y=-jumppower
		
		if is_on_floor():
			slopeangle=get_floor_normal().angle()+PI/2.0
		rotation=lerp_angle(rotation,slopeangle,0.2)
		
		#boost
		if boost&&Global.thrust>0&&dirx:
			Global.thrust-=0.5
			thrustfactor=lerp(thrustfactor,1.5,0.1)
		else:
			if Global.thrust>Global.maxthrust:
				Global.thrust=0
			thrustfactor=lerp(thrustfactor,1.0,0.1)
		
		velocity.x=speed
		velocity.y+=gravity
	else:
		velocity.y=0
		velocity.x=0
	
	#end of stun
	
	if shakemag>0:
		shakemag-=shakefade
	elif shakemag<0:
		shakemag=0
	move_and_slide()
	
	if is_on_wall():
		speed=0
	pass

func _stun():
	stun.start(stuntime)
	pass
	
