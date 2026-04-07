extends State

@onready var enemy = owner
var dash_timer = 0.0
const DASH_DURATION = 0.2
const DASH_SPEED_MULT = 3.5

func enter():
	dash_timer = 0.0
	var dir = -1 if enemy.get_node("AnimatedSprite2D").flip_h else 1
	enemy.velocity.x = dir * (enemy.speed * DASH_SPEED_MULT)
	enemy.velocity.y = 0 
	
	enemy.get_node("AnimatedSprite2D").play("dash")
	if enemy.has_node("SfxDash"):
		enemy.get_node("SfxDash").play()
		
	enemy.dash_cooldown = 3.0

func physics_update(delta: float):
	dash_timer += delta
	enemy.move_and_slide()
	
	if dash_timer >= DASH_DURATION:
		transitioned.emit(self, "Chase")
