extends State

@onready var player = owner

func enter():
	print("¡Naruto gana!")
	player.velocity = Vector2.ZERO
	player.get_node("AnimatedSprite2D").play("win")
	player.get_node("AnimatedSprite2D").offset.y = -20
	
	if player.has_node("SfxWin"):
		player.get_node("SfxWin").play()
	
	await get_tree().create_timer(4.0).timeout
	get_tree().reload_current_scene()

func exit():
	player.get_node("AnimatedSprite2D").offset.y = 0

func physics_update(delta: float):
	if not player.is_on_floor():
		player.velocity.y += player.gravity * delta
		player.move_and_slide()
	else:
		player.velocity = Vector2.ZERO
		player.move_and_slide()
