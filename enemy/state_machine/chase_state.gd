extends State

@onready var enemy = owner
var reaction_timer: float = 0.0

func enter():
	pass

func physics_update(delta: float):
	if enemy.player == null:
		return 
		
	if enemy.player.health <= 0:
		enemy.velocity = Vector2.ZERO 
		transitioned.emit(self, "Win")
		return

	if not enemy.is_on_floor():
		enemy.velocity.y += enemy.gravity * delta
		enemy.get_node("AnimatedSprite2D").play("jump")
	else:
		enemy.get_node("AnimatedSprite2D").play("move")
		enemy.jumps_made = 0 
	
	if enemy.player.global_position.y < enemy.global_position.y - 60.0:
		reaction_timer += delta
		if reaction_timer >= 0.3:
			if enemy.is_on_floor(): 
				enemy.velocity.y = enemy.jump_velocity
				enemy.jumps_made += 1
				reaction_timer = 0.0
				if enemy.has_node("SfxJump"): enemy.get_node("SfxJump").play()
				
			elif enemy.jumps_made < enemy.max_jumps and enemy.velocity.y > -100.0:
				enemy.velocity.y = enemy.double_jump_velocity
				enemy.jumps_made += 1
				reaction_timer = 0.0
				if enemy.has_node("SfxJump"): enemy.get_node("SfxJump").play()
	else:
		reaction_timer = 0.0 
	
	var distance_x = enemy.player.global_position.x - enemy.global_position.x
	
	# --- IA: DECISIÓN DE DASH ---
	# Si estás a más de 200px y ya pasaron 3 segundos desde su último Dash... ¡Vuela hacia ti!
	if abs(distance_x) > 200.0 and enemy.dash_cooldown <= 0:
		transitioned.emit(self, "Dash")
		return
	
	if abs(distance_x) > 25.0:
		var direction = sign(distance_x)
		enemy.velocity.x = direction * enemy.speed
		
		if direction < 0:
			enemy.get_node("AnimatedSprite2D").flip_h = true
		elif direction > 0:
			enemy.get_node("AnimatedSprite2D").flip_h = false
	else:
		enemy.velocity.x = 0
	
	enemy.move_and_slide()
	
	var distance_total = enemy.global_position.distance_to(enemy.player.global_position)
	var height_difference = abs(enemy.player.global_position.y - enemy.global_position.y)
	
	if distance_total < 100.0 and height_difference < 40.0:
		if enemy.is_on_floor():
			transitioned.emit(self, "Attack")
		else:
			transitioned.emit(self, "AttackAir")
