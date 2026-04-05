extends Node2D

@export var velocidad: float = 10.0

	
var pregunta = 'Cual es la capital de Nicaragua?'
var puntos = 0

func Validar_respuesta(respuesta) -> bool:
	var correcta = 'managua'
	return (respuesta.to_lower() == correcta)

func _ready():
	#print(velocidad)
	pass
	#var respuesta = 'MaNaGua'
	#
	#if Validar_respuesta(respuesta):
		#puntos = puntos + 1
		#print('Respuesta correcta')
	#else: 
		#puntos = puntos - 1
		#print('Error debes estudiar màs, puntaje: ' + str(puntos))
	
	
	
	
