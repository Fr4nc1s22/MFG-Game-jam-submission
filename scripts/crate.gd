extends Node2D
@onready var crate: StaticBody2D = $"../StaticBody2D"
@onready var area: Area2D = $"."

@onready var colshape: CollisionShape2D = $"../StaticBody2D/CollisionShape2D"
@onready var car: CharacterBody2D = $"../../../car"
@onready var boom: AudioStreamPlayer = $"../boom"


var speedbreak=300
@onready var particle: CPUParticles2D = $"../CPUParticles2D"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("crates")
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if abs(car.speed)>speedbreak:
		colshape.set_deferred("disabled",true)
	else:
		colshape.set_deferred("disabled",false)
		
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player")&&abs(car.speed)>speedbreak:
		particle.emitting=true
		area.queue_free()
		crate.queue_free()
		body.stuntime=0.1
		body.shakemag=1
		boom.playing=true
		if Global.thrust<Global.maxthrust:
			Global.thrust+=20
		
		body._stun()
	pass # Replace with function body.
