extends StaticBody2D

@onready var sprite: Sprite2D = get_node_or_null("Sprite2D")
@onready var gm: Node = $"../../gameManager"
const tex = preload("res://Assets/particle.png")
@onready var pa: GPUParticles2D = $"../GPUParticles2D"
@onready var sfx_clutter: AudioStreamPlayer2D = $"../sfx-clutter"

var durability = 6
var in_shake = true

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and in_shake == true:
		pa.spawn_particles(global_position, 2, tex)
		sfx_clutter.play_sfx()
		shake()
		

func shake():
	if durability <= 0:
		in_shake = false
		var tween = create_tween()
		tween.tween_property(sprite, "scale", Vector2.ONE * 0.75, 0.1)
		tween.tween_property(sprite, "scale", Vector2(1.0, 1.0), 0.15)
		tween.tween_property(sprite, "scale", Vector2.ONE * 1.1, 0.1)
		tween.tween_callback(queue_free)
	durability -= 1
	var tween = create_tween()
	tween.tween_property(sprite, "position:x", -1, 0.05)
	tween.tween_property(sprite, "position:x", 1, 0.05)
	tween.tween_property(sprite, "position:x", 0, 0.05)
