extends Node2D


func ArreglosGeneral() -> void:
	var arreglo: Array[int] = []
	arreglo.resize(4)
	
	var array_numeros = PackedInt32Array()
	array_numeros.resize(3)
	
	var arreglo_dinamico = ['Ismael', 10, true, 29.3, ['Edad', 19]]
	print(arreglo_dinamico)
	pass
	
func RecorrerArregloFor() -> void:
	var frutas = ['Manzana', 'Uva', 'Durazno', 'Kiwi']
	
	for f in frutas.size():
		print(frutas[f])

func _ready() -> void:
	RecorrerArregloFor()
