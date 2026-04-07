extends CharacterBody2D
class_name Player

var speed = 300.0
var jump_velocity = -400.0 
var double_jump_velocity = -350.0 
var gravity = 980.0 

var health = 3 
var enemy: CharacterBody2D 

var jumps_made: int = 0 
var max_jumps: int = 2 

var last_dash_dir: String = ""
var dash_window_timer: float = 0.0

func _process(delta: float):
	if dash_window_timer > 0:
		dash_window_timer -= delta

func take_damage(amount: int):
	health -= amount
	
	var barra = get_node_or_null("../Interface/BarPlayer")
	if barra != null:
		barra.value = health

	if health > 0:
		$StateMachine.current_state.transitioned.emit($StateMachine.current_state, "Hit")
	else:
		set_physics_process(false)
		$CollisionShape2D.set_deferred("disabled", true)
		$StateMachine.current_state.transitioned.emit($StateMachine.current_state, "Dead")
