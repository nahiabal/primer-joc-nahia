extends Node2D

var time_elapsed := 0.0  # contador de tiempo en segundos

func _process(delta):
	# Si el juego está pausado (Game Over), no contar
	if get_tree().paused:
		return

	# Sumar tiempo
	time_elapsed += delta

	# Actualizar el Label del temporizador
	var label = $TimerLabel
	if label:
		label.text = "Tiempo: " + str(floor(time_elapsed))
