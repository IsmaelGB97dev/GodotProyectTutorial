extends Node
class_name Spawner

signal on_obstacle_crash
signal on_player_score

# Arrastramos los objetos Ctrl + soltar 
const OBSTACLE_SCENE = preload("uid://b8dso5ckhe82b")
@onready var timer: Timer = $Timer

func spawn_obstacle() -> void:
	var obs_instance: Obstacle = OBSTACLE_SCENE.instantiate()
	obs_instance.on_player_crashed.connect(_on_player_crashed)
	obs_instance.on_player_score.connect(_on_player_score)
	
	# Generar los spawn fuera de la pantalla al final
	var viewport: Viewport = get_viewport()
	obs_instance.position.x = viewport.get_visible_rect().end.x + 150
	
	# Obtener posicion central
	var half_height = viewport.size.y / 2
	obs_instance.position.y = randf_range(half_height + 150, half_height - 50)
	
	add_child(obs_instance)

func stop_obstacles() -> void:
	timer.stop()
	for obs: Obstacle in get_children().filter(func(x): return x is Obstacle):
		obs.set_speed(0)

func _on_player_crashed() -> void:
	on_obstacle_crash.emit()
	stop_obstacles()

func _on_player_score() -> void:
	on_player_score.emit()

func _on_timer_timeout() -> void:
	spawn_obstacle()
