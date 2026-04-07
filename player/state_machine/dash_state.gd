extends State

@onready var player = owner
var dash_timer: float = 0.0
const DASH_DURATION = 0.2
const DASH_SPEED_MULT = 3.0

func enter():
	dash_timer = 0.0
	
	var dash_dir = -1 if player.get_node("AnimatedSprite2D").flip_h else 1
	player.velocity.x = dash_dir * (player.speed * DASH_SPEED_MULT)
	player.velocity.y = 0
	
	player.get_node("AnimatedSprite2D").play("dash")
	
	if player.has_node("SfxDash"):
		player.get_node("SfxDash").play()
	
	player.set_collision_mask_value(2, false)

func physics_update(delta: float):
	dash_timer += delta
	player.move_and_slide()
	
	if dash_timer >= DASH_DURATION:
		transitioned.emit(self, "Idle")

func exit():
	player.set_collision_mask_value(2, true)
