extends StaticBody2D

@onready var sprite: Sprite2D = get_node_or_null("Sprite2D")
@onready var gm: Node = $"../../gameManager"
const tex = preload("res://Assets/particle2.png")
@onready var pa: GPUParticles2D = $"../GPUParticles2D"
@onready var sfx_clutter: AudioStreamPlayer2D = $"../sfx-clutter"

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		pa.spawn_particles(global_position, 2, tex)
		sfx_clutter.play_sfx()
		shake()

func shake():
	var tween = create_tween()
	tween.tween_property(sprite, "position:x", -1, 0.05)
	tween.tween_property(sprite, "position:x", 1, 0.05)
	tween.tween_property(sprite, "position:x", 0, 0.05)
