extends Area2D

var speed := 150
var direction := 1
var stop_y := 48

var rng = RandomNumberGenerator.new()
var health := 5

var laser_scene = load("res://scene/enemy_laser.tscn")

signal hit(pos)

func _ready():
	var path: String = "res://assets/PNG/playerShip3_" + str(rng.randi_range(1, 4)) + ".png"
	
	$BossImage.texture = load(path)



func _process(_delta):
	if position.y < stop_y:
		position.y += speed * _delta
	else:
		if $laserTimer.is_stopped():
			$laserTimer.start()
		position.x += speed * direction * _delta
		if position.x >= get_viewport_rect().size.x - 70:
			direction = -1
		elif position.x <= 70:
			direction = 1


func _on_laser_timer_timeout():
	var laser = laser_scene.instantiate()
	get_tree().current_scene.add_child(laser)
	laser.global_position = $LaserStartPosition.global_position
	laser.connect("collision", Callable(get_tree().current_scene, "_on_meteor_collision"))

func _on_area_entered(area):
	if area.is_in_group("player_laser"):
		if health <= 0 or area.is_queued_for_deletion():
			return
		health -= 1
		area.queue_free()
		get_tree().current_scene.get_node("BossSound").play()
		hit.emit(global_position)
		if health <= 0:
			queue_free()
