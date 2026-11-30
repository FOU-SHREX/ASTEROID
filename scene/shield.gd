extends Area2D

var speed : int
var direction_x : float 
var rng = RandomNumberGenerator.new()

signal collision

func _ready():
	
	$ShieldImage.texture = load("res://assets/PNG/Power-ups/shield_bronze.png")
	var width = get_viewport().get_visible_rect().size[0]
	var random_x := rng.randi_range(0, width)
	var random_y := rng.randi_range(-150, -50)
	
	position = Vector2(random_x, random_y)
	
	speed = rng.randi_range(50, 200)
	direction_x = rng.randf_range(-1, 1)

func _process(_delta):
	position += Vector2(direction_x, 1) * speed * _delta


func _on_body_entered(_body):
	if is_queued_for_deletion():
		return
		
	collision.emit()
	queue_free()
	

func _on_area_entered(area):
	if is_queued_for_deletion():
		return
	
	collision.emit()
	area.queue_free()
	queue_free()
