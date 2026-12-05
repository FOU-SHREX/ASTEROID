extends Area2D

@export var speed = 300

signal collision

func _ready():
	$laserImage.scale = Vector2(0,0)
	var tween =  create_tween()
	tween.tween_property($laserImage, 'scale', Vector2(1, 1), 0.2).from(Vector2(0,0))


func _process(delta):
	position.y += speed * delta
	
	if global_position.y > get_viewport_rect().size.y + 100:
		queue_free()


func _on_area_entered(area):
	if area.is_in_group("player_laser"):
		area.queue_free()
		queue_free()


func _on_body_entered(body):
	if body.name == "player":
		if is_queued_for_deletion():
			return
		queue_free()
		collision.emit()
