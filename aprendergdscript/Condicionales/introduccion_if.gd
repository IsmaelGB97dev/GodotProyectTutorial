extends Node2D

@export var vehiculo: String

#func _ready() -> void:
	#var res = ""	
	#
	##if(edad >= 18):
		##res = "Es mayor"
	##else:
		##res = "Es menor"
		#
	## ======== OPERADOR TERNARIO ========
	##res =  "Es mayor" if(edad >= 18) else "Es menor"
	#
	## ========= SWITCH / MATCH ========
	##match dia:
		##1: res = "Lunes"
		##2: res = "Martes"
		##3: res = "Miercoles"
		##4: res = "Jueves"
		##5: res = "Viernes"
		##6: res = "Sabado"
		##7: res = "Domingo"
	#
	#match vehiculo:
		#'carro', 'caponera', 'moto', 'camioncito':
			#res = "Es liviano"
		#'camion', 'cabezal', 'tractor', 'bus':
			#res = "Es pesado"
		#_: 
			#res = "Vehiculo sin categoria"
	#print(res)
