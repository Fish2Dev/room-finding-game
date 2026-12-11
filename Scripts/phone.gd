extends StaticBody2D


var tween: Tween

@onready var phone: StaticBody2D = $"."
var posi: Array[Vector2] = [
	Vector2(37, 4),
	Vector2(38, -9),
	Vector2(0, -14),
	Vector2(-43, -7),
	Vector2(-60, -13),
	Vector2(-64, 80),
	Vector2(-208, -175),
	Vector2(152, -118),
	Vector2(216,-118),
	Vector2(567, -81),
	Vector2(592, -81),
	Vector2(567, -66),
	Vector2(567, -98),
	Vector2(542, -81),
	Vector2(615, -12),
	Vector2(550, -81),
	Vector2(564, -81),
	Vector2(392, -180),
	Vector2(423, -180),
	Vector2(578, -81),
	Vector2(270, -172),
	Vector2(290, -135),
	Vector2(320, -135),
	Vector2(350, -135),
	Vector2(380, -135),
	Vector2(410, -135),
	Vector2(565, -6),
	Vector2(615, 33),
	Vector2(285, 60),
	Vector2(345, 60),
	Vector2(405, 60),
	Vector2(345, 20),
	Vector2(405, 20),
	Vector2(285, 20),
	Vector2(598, 33)
]
var random_pos = randi_range(1, posi.size()) - 1

func _ready():
	input_pickable = true
	phone.position = posi[random_pos]



func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		get_tree().reload_current_scene()


func reveal():
	input_pickable = true
	tween = create_tween()
	tween.tween_property(self, "position", Vector2(-13.0, 0.0), 1.0)
