# cactus
extends Area2D

var velocitat: Vector2 = Vector2(0, 0)
var velocitat_max = 300
var start_position: Vector2  

func _ready() -> void:
	add_to_group("Cactus")
	start_position = position  
	monitoring = true  
	
	connect("body_entered", Callable(self, "_on_body_entered"))

func _process(delta: float) -> void:
	
	velocitat = Vector2.LEFT * velocitat_max
	position += velocitat * delta

	
	var screen_width = get_viewport_rect().size.x
	if position.x < -50:  
		reset_position(screen_width)

func _on_timer_timeout() -> void:
	velocitat_max *= 1.1


func _on_body_entered(body):
	if body.is_in_group("Player"):  
		body.die()


func reset_position(screen_width):
	
	position.x = screen_width + randf() * 200
	
	position.y = start_position.y
