extends Node
var level = 1
@onready var timer: Timer = $"../level1/Timer"
@onready var label: Label = $"../UIElements/Labels/TimerLabel"


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()

func _process(delta: float) -> void:
	label.text = str(int(round(timer.time_left)))
