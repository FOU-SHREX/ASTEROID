extends Node2D

var meteor_scene: PackedScene = load("res://scene/meteor.tscn")
var laser_scene: PackedScene = load("res://scene/laser.tscn")
var shield_scene: PackedScene = load("res://scene/shield.tscn")
var relife_scene: PackedScene = load("res://scene/re_life.tscn")
var multishot_scene: PackedScene = load("res://scene/multi_shot.tscn")
var boss_scene: PackedScene = load("res://scene/boss.tscn")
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
	var offsets = [0]
	
	if $player.multishot_active:
		offsets = [-40, -20, 0, 20, 40]
	
	for offset in offsets:
		var laser = laser_scene.instantiate()
		$Lasers.add_child(laser)
		laser.global_position = pos + Vector2(offset, 0)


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

func _on_multi_shot_timer_timeout():
	var multishot = multishot_scene.instantiate()
	$MultiShot.add_child(multishot)
	multishot.connect("collision", _on_multi_shot_collision)
	

func _on_multi_shot_collision():
	$player.activate_multishot()


func _on_boss_timer_timeout():
	if $Boss.get_child_count() > 0:
		return
	var boss = boss_scene.instantiate()
	$Boss.add_child(boss)
	boss.global_position = Vector2(get_viewport_rect().size.x / 2, -100)
	boss.connect("hit", _on_boss_hit, CONNECT_DEFERRED)
	
func _on_boss_hit(pos):
	var random_powerup = randi_range(1, 3)
	
	if random_powerup == 1:
		var shield = shield_scene.instantiate()
		$Shield.add_child(shield)
		shield.global_position = pos + Vector2(0, 40)
		shield.connect("collision", _on_shield_collision)
	
	elif  random_powerup == 2:
		var relife = relife_scene.instantiate()
		$ReLife.add_child(relife)
		relife.global_position = pos + Vector2(0, 40)
		relife.connect("collision", _on_re_life_collision)
		
	elif  random_powerup == 3:
		var multishot = multishot_scene.instantiate()
		$MultiShot.add_child(multishot)
		multishot.global_position = pos + Vector2(0, 40)
		multishot.connect("collision", _on_multi_shot_collision)
