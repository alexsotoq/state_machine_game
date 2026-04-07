extends State

@onready var player = owner

func enter():
	player.velocity = Vector2.ZERO
	player.get_node("AnimatedSprite2D").play("dead")
	
	if player.has_node("SfxDead"):
		player.get_node("SfxDead").play()
	
	player.get_node("CollisionShape2D").set_deferred("disabled", true)
	
func physics_update(delta: float):
	if not owner.is_on_floor():
		owner.velocity.y += owner.gravity * delta
		owner.move_and_slide() 
	else:
		owner.velocity = Vector2.ZERO
