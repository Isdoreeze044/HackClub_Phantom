extends Node2D

@onready var timer: Timer = $Timer
@export var spike_scene: PackedScene
@export var min_spawn_time = 1
@export var max_spawn_time = 2

func _ready() -> void:
	randomize_spawn_time()

func randomize_spawn_time():
	timer.wait_time = randf_range(min_spawn_time,max_spawn_time)

func _on_timer_timeout() -> void:
	var spike = spike_scene.instantiate()
	get_parent().add_child(spike)
	
	spike.position = Vector2(1597, 361)
	
	randomize_spawn_time()
	timer.start()
