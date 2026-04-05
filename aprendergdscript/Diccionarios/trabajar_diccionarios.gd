extends Node2D

func _ready() -> void:
	var diccionario: Dictionary = {}
	var posiciones: Dictionary[String, float] = {
		"jugador1": 23.2,
		'enemigo1': 299.9
	}
	
	
	
	var jugador: Dictionary = {
		"nombre": "Ismael",
		"edad": 28,
		"altura": 1.63,
		"infectado": false,
		"vehiculos": ['Moto', 'Camioneta']
	}
	
	jugador.set("peso", 150.2)
	print(jugador)
	jugador.erase('altura')
	print(jugador)
	
	print(jugador.values())
	
	
	
