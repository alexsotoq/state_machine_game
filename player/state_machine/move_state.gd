extends State

@onready var player = owner

func enter():
	pass

func physics_update(delta: float):
	if not player.is_on_floor():
		player.velocity.y += player.gravity * delta
		player.get_node("AnimatedSprite2D").play("jump")
	else:
		player.get_node("AnimatedSprite2D").play("move")
		player.jumps_made = 0 

	if Input.is_action_just_pressed("jump"):
		if player.is_on_floor(): 
			player.velocity.y = player.jump_velocity
			player.jumps_made += 1
			if player.has_node("SfxJump"): player.get_node("SfxJump").play()
		elif player.jumps_made < player.max_jumps:
			player.velocity.y = player.double_jump_velocity
			player.jumps_made += 1
			if player.has_node("SfxJump"): player.get_node("SfxJump").play()

	if Input.is_action_just_pressed("move_left") or Input.is_action_just_pressed("move_right"):
		var current_dir = "left" if Input.is_action_just_pressed("move_left") else "right"
		
		if current_dir == player.last_dash_dir and player.dash_window_timer > 0:
			transitioned.emit(self, "Dash")
			return
		else:
			player.last_dash_dir = current_dir
			player.dash_window_timer = 0.25

	var direction = Input.get_axis("move_left", "move_right")
	if direction != 0:
		player.velocity.x = direction * player.speed
		player.get_node("AnimatedSprite2D").flip_h = (direction < 0)
	else:
		player.velocity.x = 0
		transitioned.emit(self, "Idle")

	if Input.is_action_just_pressed("attack"):
		transitioned.emit(self, "Attack" if player.is_on_floor() else "AttackAir")

	player.move_and_slide()
