extends Control

var level_scene: PackedScene = load("res://scene/level.tscn")

func _ready():
	$CenterContainer/VBoxContainer/Label2.text = $CenterContainer/VBoxContainer/Label2.text + str(Global.score)

func _process(_delta):
	if Input.is_action_just_pressed("enter"):
		get_tree().change_scene_to_packed(level_scene)
