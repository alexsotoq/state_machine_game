extends State

@onready var enemy = owner
var wait_time: float = 0.0
var timer: float = 0.0

func enter():
	print("Enemigo: Cansado (Cooldown)")
	
	# Solo detenemos su movimiento horizontal al principio, por si iba corriendo
	enemy.velocity.x = 0 
	enemy.get_node("AnimatedSprite2D").play("idle")
	
	# Si Naruto murió, Sasuke se queda descansando mucho tiempo (Victoria)
	if enemy.player != null and enemy.player.health <= 0:
		wait_time = 999999.0 
	else:
		wait_time = randf_range(2.0, 4.0) 
	
	timer = 0.0

func physics_update(delta: float):
	if not enemy.is_on_floor():
		enemy.velocity.y += enemy.gravity * delta
	else:
		enemy.velocity.x = 0
		
	enemy.move_and_slide()
	
	if enemy.player != null and enemy.player.health <= 0:
		return

	timer += delta
	if timer >= wait_time:
		transitioned.emit(self, "Chase")
