extends Area2D
@onready var car: Node2D = $".."
@onready var boom: AudioStreamPlayer = $"../boom"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.hp-=1
		var bodypos=body.position
		var bodyangle=get_angle_to(bodypos)
		var knockx=-cos(bodyangle)*300
		var knocky=-300
		boom.playing=true
		Global.thrust+=body.thrust
		car.speed=knockx
		car.vely=knocky
		car.stun.start(0.1)
		car.shakemag=1
		
	pass # Replace with function body.
