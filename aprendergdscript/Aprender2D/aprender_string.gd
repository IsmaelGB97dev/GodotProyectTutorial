extends Node2D

var nombre = 'Ismael'
var edad = 10

var long = nombre.length()

func validar_edad():
	if(edad <= 18):
		print(nombre + ' es menor de edad')
	else:
		print(nombre + ' puedes comprar cervezas')


func _ready():
	#validar_edad()
	pass
