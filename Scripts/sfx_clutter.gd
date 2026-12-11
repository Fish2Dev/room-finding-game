extends AudioStreamPlayer2D
@onready var sfx_clutter: AudioStreamPlayer2D = $"."


func play_sfx():
	sfx_clutter.play()
