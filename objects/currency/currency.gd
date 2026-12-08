extends Area2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var inc=0
var startpos=position
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("default")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	inc+=0.1
	
	anim.position.y=startpos.y+sin(inc)*2
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Global.cash+=1
		self.queue_free()
	pass # Replace with function body.
