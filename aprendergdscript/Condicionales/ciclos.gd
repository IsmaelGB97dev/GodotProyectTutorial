extends Node2D

@export var nombre: String = ""

# ======== CICLO FOR ===========
func deletrear():
	for i in range(0, nombre.length()):
		print(nombre[i])


# ======== CICLO WHILE =========
#func show_tabla():
	#var m = 1
	#while(m <= 12):
		#print("%s x %s = %s" %[m, numero, (numero*m)])
		#m = m + 1
	
func _ready() -> void:
	deletrear()
	pass
