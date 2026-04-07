extends State

@onready var player = owner

func enter():
	player.velocity.x = 0
	
	# Salvavidas para el audio
	if player.has_node("SfxAttack"):
		player.get_node("SfxAttack").play() 
	
	player.get_node("AnimatedSprite2D").play("attack")
	
	if player.enemy != null:
		var distance = player.global_position.distance_to(player.enemy.global_position)
		if distance < 80.0:
			player.enemy.take_damage(1)
			
			if player.enemy.health <= 0:
				await player.get_tree().create_timer(0.1).timeout
				transitioned.emit(self, "Win")
				return

func physics_update(delta: float):
	if not player.is_on_floor():
		player.velocity.y += player.gravity * delta
	player.move_and_slide()
	
	if not player.get_node("AnimatedSprite2D").is_playing():
		transitioned.emit(self, "Idle")
