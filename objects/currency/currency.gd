extends Area2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var playercam: Camera2D = $"../../playercam"
@onready var coin: AudioStreamPlayer = $coin




var inc=0
var startpos=position
var follow=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("default")

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	inc+=0.1
	anim.position.y=startpos.y+sin(inc)*2
	var camsize=playercam.get_viewport_rect().size
	if follow:
		position.x=lerp(position.x,playercam.position.x-camsize.x/3,0.03)
		position.y=lerp(position.y,playercam.position.y-camsize.y/2,0.03)
		if round(position.x)==round(playercam.position.x-camsize.x/3)&&round(position.y)==round(playercam.position.y-camsize.y/2):
			self.queue_free()
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if !follow:
			Global.cash+=1
			coin.playing=true
		follow=true
	pass # Replace with function body.
