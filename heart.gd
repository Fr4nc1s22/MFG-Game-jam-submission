extends Area2D
@onready var part: CPUParticles2D = $CPUParticles2D
@onready var sprite: Sprite2D = $Sprite2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var heart: AudioStreamPlayer = $heart

var starty=position.y
var active=true
var inc=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if active:
		inc+=0.05
		
		sprite.offset.y=starty+sin(inc)*4
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if active:
			part.emitting=true
			Global.hp+=1
			active=false
			sprite.queue_free()
			heart.playing=true
	pass # Replace with function body.
