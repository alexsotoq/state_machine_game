extends Node2D

func _ready():
	var jugador = $Player
	var enemigo = $Enemy
	
	enemigo.player = jugador
	jugador.enemy = enemigo
