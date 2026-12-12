extends CharacterBody2D

var gravity=10
var follow=false
var targetx=0
var maxspeed=150
var acceleration=3
var speed=0
var knockback=100
var hp=1
var thrust=20
@onready var car: CharacterBody2D = $"../../car"
@onready var react: Timer = $react
@onready var hitcheck: CollisionShape2D = $colcheck/hitcheck
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	anim.play("idle")
	add_to_group("enemy")


func _physics_process(delta: float) -> void:
	if react.time_left==0:
		if follow:
			anim.play("walk")
			if speed!=0:
				anim.scale.x=sign(-speed)
			if is_on_wall():
				speed=0
			if abs(speed)<maxspeed:
					speed+=acceleration*sign(car.position.x-position.x)
			else:
				speed-=acceleration*sign(speed)
	else:
		anim.play("detected")
	if hp<=0:
		queue_free()
	
	velocity.x=speed
	velocity.y+=gravity
	move_and_slide()


func _on_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		follow=true
		targetx=body.position.x
		react.start()
		
	
	pass # Replace with function body.


func _on_attack_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if !body.attacking:
			body.knockback=300*sign(body.position.x-position.x)
			body.velocity.y=-200
			speed=0
			body.shakemag=2
			if Global.hp>0:
				Global.hp-=1
	pass # Replace with function body.
