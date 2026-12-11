extends StaticBody2D

@onready var sprite: Sprite2D = get_node_or_null("Sprite2D")
@onready var gm: Node = $"../../gameManager"
@onready var cs: CollisionShape2D = $CollisionShape2D

var move_switch = 0
var tween: Tween
const tex = preload("res://Assets/particle3.png")
@onready var pa: GPUParticles2D = $"../GPUParticles2D"
@onready var sfx_clutter: AudioStreamPlayer2D = $"../sfx-clutter"

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		pa.spawn_particles(global_position, 2, tex)
		sfx_clutter.play_sfx()
		if move_switch == 0:
			if tween and tween.is_running():
				return
			move_switch = 1
			tween = create_tween()
			tween.tween_property(sprite, "position:y", sprite.position.y + 10, 0.15)
			tween.tween_property(cs, "position:y", cs.position.y + 10, 0.15)
		elif move_switch == 1:
			if tween and tween.is_running():
				return
			move_switch = 0
			tween = create_tween()
			tween.tween_property(sprite, "position:y", sprite.position.y - 10, 0.15)
			tween.tween_property(cs, "position:y", cs.position.y - 10, 0.15)
