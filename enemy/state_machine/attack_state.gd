extends State

@onready var enemy = owner
var attack_timer: float = 0.0
var attack_duration: float = 1.0 

func enter():
	attack_timer = 0.0
	enemy.velocity.x = 0 
	
	if enemy.has_node("SfxAttack"):
		enemy.get_node("SfxAttack").play()
	
	enemy.get_node("AnimatedSprite2D").play("attack")
			
	if enemy.player != null:
		var distance = enemy.global_position.distance_to(enemy.player.global_position)
		if distance < 80.0:
			enemy.player.take_damage(1)
			# Si te mata, celebra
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
