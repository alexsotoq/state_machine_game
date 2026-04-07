extends CharacterBody2D
class_name Enemy

var speed = 150.0 
var jump_velocity = -500.0 
var double_jump_velocity = -450.0 
var gravity = 980.0 

var jumps_made: int = 0 
var max_jumps: int = 2 

var dash_cooldown: float = 0.0 

var player: CharacterBody2D 
var health = 3

func _process(delta):
	if dash_cooldown > 0:
		dash_cooldown -= delta

func take_damage(amount: int):
	health -= amount

	# Corregimos la ruta a Interface y BarEnemy
	var barra = get_node_or_null("../Interface/BarEnemy")
	if barra != null:
		barra.value = health

	if health > 0:
		$StateMachine.current_state.transitioned.emit($StateMachine.current_state, "Hit")
	else:
		set_physics_process(false)
		$CollisionShape2D.set_deferred("disabled", true)
		$StateMachine.current_state.transitioned.emit($StateMachine.current_state, "Dead")
