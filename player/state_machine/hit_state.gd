extends State

@onready var player = owner
var hit_timer: float = 0.0

func enter():
	hit_timer = 0.0
	player.velocity = Vector2.ZERO
	player.get_node("AnimatedSprite2D").play("hit")
	print("¡El jugador recibió daño!")
	player.get_node("SfxHit").play()

func physics_update(delta: float):
	hit_timer += delta
	# Después de un ratito (0.3 seg), regresa a estar quieto (Idle)
	if hit_timer >= 0.3: 
		transitioned.emit(self, "Idle")

func exit():
	pass
