extends Node2D

var meteor_scene: PackedScene = load("res://scene/meteor.tscn")
var laser_scene: PackedScene = load("res://scene/laser.tscn")
var shield_scene: PackedScene = load("res://scene/shield.tscn")
var relife_scene: PackedScene = load("res://scene/re_life.tscn")
var health := 5

func _ready():
	start_relife_timer()
	get_tree().call_group('ui', 'set_helth', health)
	
	var size = get_viewport().get_visible_rect().size
	var rng := RandomNumberGenerator.new()
	for star in $Stars.get_children():
		var random_x = rng.randi_range(0, size.x)
		var random_y = rng.randi_range(0, size.y)
		star.position = Vector2(random_x, random_y)
		
		var random_scale = rng.randf_range(0.5, 2)
		star.scale = Vector2(random_scale, random_scale)
		
		star.speed_scale = rng.randf_range(0.03, 0.1)

func _on_meteor_timer_timeout():
	
	var meteor = meteor_scene.instantiate()
	
	$Meteor.add_child(meteor)
	
	meteor.connect('collision', _on_meteor_collision)
	
func _on_meteor_collision():
	if $player.shield_active:
		return
		
	health -= 1
	get_tree().call_group('ui', 'set_helth', health)
	$player.play_collision_sound()
	
	if health <= 0:
		get_tree().change_scene_to_file.call_deferred("res://scene/game_over.tscn")

func _on_player_laser(pos):
	var laser = laser_scene.instantiate()
	$Lasers.add_child(laser)
	laser.position = pos


func _on_shield_timer_timeout():
	var shield = shield_scene.instantiate()
	$Shield.add_child(shield)
	shield.connect("collision", _on_shield_collision)	

func _on_shield_collision():
	$player.activate_shield()

func start_relife_timer():
	var random_time = randi_range(60, 300)
	$ReLifeTimer.start(random_time)

func _on_re_life_timer_timeout():
	var relife = relife_scene.instantiate()
	$ReLife.add_child(relife)
	relife.connect("collision", _on_re_life_collision)
	start_relife_timer()
	
func _on_re_life_collision():
	if health <= 0:
		return
		
	if health < 5:
		health += 1
		get_tree().call_group('ui', 'set_helth', health)
		$ReLifeSound.play()
	
