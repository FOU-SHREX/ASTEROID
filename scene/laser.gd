extends Area2D

@export var speed = 500

func _ready():
	$laserImage.scale = Vector2(0,0)
	var tween =  create_tween()
	tween.tween_property($laserImage, 'scale', Vector2(1, 1), 0.2).from(Vector2(0,0))

func _process(delta):
	position.y -= speed * delta
	
	if global_position.y < -100:
		queue_free()
