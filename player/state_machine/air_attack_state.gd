extends State

@onready var player = owner
var attack_timer: float = 0.0
var attack_duration: float = 0.6

func enter():
	attack_timer = 0.0
	player.velocity.x = player.velocity.x * 0.5 
	
	if player.has_node("SfxAttackAir"):
		player.get_node("SfxAttackAir").play()
	
	player.get_node("AnimatedSprite2D").play("attackAir")
			
	if player.enemy != null:
		var distance = player.global_position.distance_to(player.enemy.global_position)

		if distance < 90.0: 
			player.enemy.take_damage(1)

func physics_update(delta: float):
	if not player.is_on_floor():
		player.velocity.y += player.gravity * delta
	
	player.move_and_slide()

	attack_timer += delta
	if attack_timer >= attack_duration:
		if player.is_on_floor():
			transitioned.emit(self, "Idle")
		else:
			transitioned.emit(self, "Move")
