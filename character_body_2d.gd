# personatge
extends CharacterBody2D

@export var jump_force := -1500
@export var gravity := 1800

func _ready():
	
	add_to_group("Player") 


func die():
	$SonidoMuerte.play()
	print("¡Has mort!")
	
	get_tree().paused = true  
	

	
	var label = get_tree().current_scene.get_node("LabelGameOver")
	if label:
		label.visible = true
		
		if label.has_method("set_position"):
			var viewport_size = get_viewport().get_visible_rect().size
			var label_size = label.get_size() if label.has_method("get_size") else Vector2(0, 0)
			label.position = viewport_size / 2 - label_size / 2


func _physics_process(delta):
	
	if not is_on_floor():
		velocity.y += gravity * delta
		

	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_force

	
	move_and_slide()
