extends State

@onready var enemy = owner
var attack_timer: float = 0.0
var attack_duration: float = 0.6 

func enter():
	attack_timer = 0.0
	enemy.velocity.x = enemy.velocity.x * 0.5 
	
	if enemy.has_node("SfxAttackAir"):
		enemy.get_node("SfxAttackAir").play()
	
	enemy.get_node("AnimatedSprite2D").play("attackAir") 
			
	if enemy.player != null:
		var distance = enemy.global_position.distance_to(enemy.player.global_position)
		if distance < 90.0: 
			enemy.player.take_damage(1)
			if enemy.player.health <= 0:
				await enemy.get_tree().create_timer(0.1).timeout
				transitioned.emit(self, "Win")
				return

func physics_update(delta: float):
	if not enemy.is_on_floor():
		enemy.velocity.y += enemy.gravity * delta
	enemy.move_and_slide()

	attack_timer += delta
	if attack_timer >= attack_duration:
		transitioned.emit(self, "Cooldown")
