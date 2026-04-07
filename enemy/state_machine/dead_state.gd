extends State

@onready var enemy = owner

func enter():
	print("¡Enemigo derrotado!")
	enemy.velocity = Vector2.ZERO
	enemy.get_node("SfxDead").play()
	enemy.get_node("AnimatedSprite2D").play("dead")
	enemy.get_node("CollisionShape2D").set_deferred("disabled", true)

func physics_update(delta: float):
	if not owner.is_on_floor():
		owner.velocity.y += owner.gravity * delta
		owner.move_and_slide()
	else:
		owner.velocity = Vector2.ZERO
