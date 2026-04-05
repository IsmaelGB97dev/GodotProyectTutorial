extends Node2D

#var jugadores: Array[String] = ['Player1', 'Player2']
#var elementos = ['Piedra', 'Papel', 'Tijeras']
#var resultados: Array[String] = []
#
#func Calc_ganador(opcion1, opcion2) -> String:
	#var res = ''
	#if(opcion1 == opcion2):
		#return 'EMPATE'
	#elif((opcion1 == 'Piedra' and opcion2 == 'Papel') or 
		 #(opcion1 == 'Papel' and opcion2 == 'Piedra')):
		#res = 'Papel'
	#elif((opcion1 == "Papel" and opcion2 == "Tijeras") or 
		 #(opcion1 == "Tijeras" and opcion2 == "Papel")):
		#res = "Tijeras"
	#elif((opcion1 == "Piedra" and opcion2 == "Tijeras") or 
		 #(opcion1 == "Tijeras" and opcion2 == "Piedra")):
		#res = "Piedra"
		#
	#if(opcion1 == res):
		#return jugadores[0]
	#else: 
		#return jugadores[1]
#
#func Fin_juego() -> int:
	#var res1 = resultados.count(jugadores[0])
	#var res2 = resultados.count(jugadores[1])
	#if(res1 >= 3 or res2 >= 3):
		#return 0 if(res1 > res2) else 1
	#else: 
		#return -1
			#
#func Piedra_papel() -> void:
	#var fin = -1
	#var res = ""
	#var contador = 1
	#
	#while(fin == -1):
		#var azar1: int = randf_range(0, 3)
		#var azar2: int = randf_range(0, 3)
		#res = Calc_ganador(elementos[azar1], elementos[azar2])
		#resultados.append(res)
		#
		#print('Juego #%s - %s: %s | %s: %s ==> GANADOR: %s' 
			#%[contador, jugadores[0], elementos[azar1],
			  #jugadores[1], elementos[azar2], res.to_upper()])
		#contador += 1
		#fin = Fin_juego()
		#
	#print('GANADOR ABSOLUTO: %s' % jugadores[fin].to_upper())
	#

var preguntas = [[1, ['Capital de Nicaragua?', 'Managua']],
				 [2, ['Color de pare en semafaro?', 'Rojo']],
				 [3, ['Abreviatura Banco de Finanzas?', 'BDF']],
				 [4, ['Color de la iglesia?', 'Amarrillo']],
				 [5, ['Nariz en ingles?', 'Nose']]
				]
var posibleRespuestas: Array[String] = ['Managua', 'Rojo', 'BDF', 'Amarrillo', 'Nose']
var preguntadas = []
var respondidas = []

func Validar_resultados() -> void:
	var indice = 0
	
	print('\n====== RESULTADOS ======')
	while(indice < preguntadas.size()):
		if(preguntas[preguntadas[indice]][1][1] == respondidas[indice]):
			print('-CORRECTA: %s [R = %s]' %[preguntas[preguntadas[indice]][1][0], 
											preguntas[preguntadas[indice]][1][1]])
		else: 
			print('INCORRECTA: %s [R = %s | T = %s]' %[preguntas[preguntadas[indice]][1][0],
													   preguntas[preguntadas[indice]][1][1],
													   respondidas[indice]])
		indice += 1

func Preguntados() -> void:
	var azarPregunta: int
	var azarRespuesta: int
	var cont: int = 1
	var res: String = ''
	
	while(preguntadas.size() < preguntas.size()):
		azarPregunta = randf_range(0, preguntas.size())
		
		res = ""
		
		if(preguntadas.count(azarPregunta) == 0):
			preguntadas.append(azarPregunta)
			print("Pregunta #%s: %s" %[cont, preguntas[azarPregunta][1][0]])
			
			while(res == ''):
				azarRespuesta = randf_range(0, posibleRespuestas.size())
				if(respondidas.count(posibleRespuestas[azarRespuesta]) == 0):
					respondidas.append(posibleRespuestas[azarRespuesta])
					res = posibleRespuestas[azarRespuesta]
					print('\tRespuesta = %s' %posibleRespuestas[azarRespuesta])
		
		cont += 1
	
	Validar_resultados()
	

func Disparar(quien: String, arma: String) -> String:
	return('\n%s ha disparado su %s' %[quien, arma])
	
	
func _ready() -> void:
	print(Disparar('Jugador1', 'Revolver'),
		Disparar('Enemigo1', 'Escopeta')
	)
	#Preguntados()
	#Piedra_papel()



#func _ready():
	##nombre = 'Ismael'
	##print('Esta es la aventura de ' + nombre)
	##Saludar()
	#pass
#
#func Saludar():
	#var saludo = 'Hola a todos, yo soy ' + nombre
	#print(saludo)
	#pass

#var numero_natural = 23
#var numero = -30
#var numero_real = 2.5
#var otro_numero_real = 18.2
#
#var edad_juan = 25
#var edad_pedro = 20
#
#func _ready():
	#var suma_edades = edad_juan + edad_pedro  # 45
	#var resta_edades = edad_juan - edad_pedro # 5
	#var div_edades = edad_juan / edad_pedro		# 1
	#var mult_edades = edad_juan * edad_pedro 		# 500
	#var modulo_edades = edad_juan % edad_pedro   # 5
	#
	#var resultado = "Suma: %s\nResta: %s\nDivision: %s\nMultiplicacion: %s\nModulo: %s" %[suma_edades, resta_edades, div_edades, mult_edades, modulo_edades]
	#
	#print(resultado)
	#pass #Aqui termina la funcion
