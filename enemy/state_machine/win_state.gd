extends State

@onready var enemy = owner

func enter():
	print("¡Sasuke gana!")
	enemy.velocity = Vector2.ZERO
	enemy.get_node("AnimatedSprite2D").play("win")
	enemy.get_node("AnimatedSprite2D").offset.y = -20

	if enemy.has_node("SfxWin"):
		enemy.get_node("SfxWin").play()

	await get_tree().create_timer(4.0).timeout
	get_tree().reload_current_scene()

func physics_update(delta: float):
	if not enemy.is_on_floor():
		enemy.velocity.y += enemy.gravity * delta
		enemy.move_and_slide()
	else:
		enemy.velocity = Vector2.ZERO
		enemy.move_and_slide()
