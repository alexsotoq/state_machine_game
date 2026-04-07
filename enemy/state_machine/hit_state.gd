extends State

@onready var enemy = owner

func enter():
	enemy.velocity.x = 0
	enemy.get_node("AnimatedSprite2D").play("hit")

func physics_update(delta: float):
	if not enemy.is_on_floor():
		enemy.velocity.y += enemy.gravity * delta
	enemy.move_and_slide()

	if not enemy.get_node("AnimatedSprite2D").is_playing():
		transitioned.emit(self, "Chase")
