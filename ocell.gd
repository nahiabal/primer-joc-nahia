extends  Area2D

var velocitat: Vector2 = Vector2(0, 0)
var velocitat_max = 100

func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	velocitat = Vector2.LEFT * velocitat_max
	position += velocitat * delta


func _on_timer_timeout() -> void:
	velocitat_max *= 4
	
