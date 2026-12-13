extends CharacterBody2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@export var crate: Node2D
@onready var stun: Timer = $stun
@onready var ds: CanvasLayer = $death/CanvasLayer
@onready var playercam: Camera2D = $"../playercam"
@onready var hitbox: CollisionShape2D = $platbox
@onready var respawntime: Timer = $respawntime
@onready var hittime: Timer = $hittime
@onready var hitcheck: CollisionShape2D = $colcheck/hitcheck
@onready var respawn: AudioStreamPlayer = $respawn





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
var thrustpower=10
var boost = Input.is_action_pressed("boost")
var shakemag=0
var shakefade=0.1
var boosting=false
var respawning=false
var knockback=0
var dead=false
var vely=0
var attacking=false
func _ready() -> void:
	hitcheck.set_deferred("disabled", true)
	add_to_group("player")
	ds.offset.y=600
	pass
func _physics_process(_delta: float) -> void:
	if !respawning:
		var size= playercam.get_viewport_rect().size
		ds.offset.y=lerp(ds.offset.y,0.0,0.1)
	else:
		var size=playercam.get_viewport_rect().size
		ds.offset.y=lerp(ds.offset.y,size.y+20,0.1)
	
	
	anim.play("idle")
	var dirx = Input.get_axis("left","right")
	var jump = Input.is_action_just_pressed("jump")
	boost = Input.is_action_pressed("boost")
	var parry= Input.is_action_just_pressed("parry")
	if Global.hp==0:
		if respawntime.time_left==0:
			respawntime.start()
		if respawning:
			stun.start(10)

			_respawn()
		
	
	#start of stun
	if stun.time_left==0 and Global.controls and !dead:
		#animation
		anim.skew=lerp(anim.skew,deg_to_rad(15*dirx*clamp(int(boosting)*2,1,2)),0.1)
		anim.scale.x=lerp(anim.scale.x,spritex,0.2)
		if dirx:
			
			spritex=dirx
			if abs(speed)<maxspeed:
				if sign(speed)==dirx:
					speed+=acceleration*dirx
				else:
					speed+=acceleration*dirx*counterSpeedFactor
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
		if boost&&Global.thrust>0:
			Global.thrust-=0.5
			speed+=thrustpower*spritex
			boosting=true
			shakemag=1
		else:
			if Global.thrust>Global.maxthrust:
				Global.thrust=Global.maxthrust
			boosting=false
		
		#attack
		hitcheck.position.x=29.0*spritex
		if parry&&hittime.time_left==0:
			hittime.start()
			hitcheck.set_deferred("disabled", false)
			attacking=true
		
			
		
		
		velocity.x=speed
		velocity.y+=gravity
	else:
		velocity.y=0
		velocity.x=0
	
	#end of stun
	
	if position.y>128:
		_respawn()
	
	if shakemag>0:
		shakemag-=shakefade
	elif shakemag<0:
		shakemag=0
	
	if knockback!=0:
		speed=knockback
		knockback=0
		
	
	move_and_slide()
	
	if is_on_wall():
		speed=0
	pass

func _stun():
	stun.start(stuntime)
	pass
	

func _respawn():
	respawning=true
	dead=true
	if !respawn.playing:
		respawn.playing=true
	var size=playercam.get_viewport_rect().size
	
	if ds.offset.y>size.y:
		get_tree().reload_current_scene()
		Global.hp=3
		Global.thrust=Global.maxthrust


func _on_respawntime_timeout() -> void:
	_respawn()
	
	Global.deaths+=1
	pass # Replace with function body.
	

	


func _on_stun_timeout() -> void:
	velocity.y=vely
	vely=0


func _on_hittime_timeout() -> void:
	hitcheck.set_deferred("disabled", true)
	attacking=false
	pass # Replace with function body.
