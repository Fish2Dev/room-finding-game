extends GPUParticles2D

@onready var p_scene: GPUParticles2D = $"."
# preload particles
# const tex = preload("res://Assets/particle.png")

var tween: Tween
var particles = 0

func spawn_particles(pos, num, text):
	var p: GPUParticles2D = p_scene.duplicate()
	p.local_coords = true
	p.one_shot = true
	p.z_index = 1
	p.global_position = pos
	pos -= Vector2(randi_range(-30, 30), randi_range(-10, -30))
	tween = create_tween()
	tween.tween_property(p, "position", pos, 1)
	p.texture = text
	p.amount = num
	
	get_parent().add_child(p)
	p.emitting = true
	particles += num
	
	
