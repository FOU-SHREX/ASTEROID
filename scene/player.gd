extends CharacterBody2D

@export var speed := 500
var can_shoot : bool = true
var shield_active := false
var multishot_active := false

signal laser(pos)

func _ready():
	position = Vector2(100, 500)

func play_collision_sound():
	$DamageSound.play()

func _process(_delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	move_and_slide()
	
	if Input.is_action_just_pressed("shoot") and can_shoot:
		laser.emit($LaserStartPosition.global_position)
		can_shoot = false
		$LaserTimer.start()
		$LaserSound.play()
		

func _on_laser_timer_timeout():
	can_shoot = true

func activate_shield():
	shield_active = true
	$playerImage.hide()
	$ShieldAnimation.show()
	$ShieldAnimation.play("default")
	$ShieldSound.play()
	$ShieldTimer.start()


func _on_shield_timer_timeout():
	shield_active = false
	$ShieldAnimation.stop()
	$ShieldAnimation.hide()
	$playerImage.show()
	
func activate_multishot():
	multishot_active = true
	$MultiShotTimer.start()
	$MultiShotSound.play()

func _on_multi_shot_timer_timeout():
	multishot_active = false
