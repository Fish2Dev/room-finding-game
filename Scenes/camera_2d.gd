extends Camera2D

var cam_mov = 5

func event_cam_slow(slow):
	cam_mov = slow
func event_cam_fast(fast):
	cam_mov = fast

func _process(delta: float) -> void:
	if Input.is_action_pressed("camera_up"):
		self.position.y -= cam_mov
	elif Input.is_action_pressed("camera_down"):
		self.position.y += cam_mov
	elif Input.is_action_pressed("camera_left"):
		self.position.x -= cam_mov
	elif Input.is_action_pressed("camera_right"):
		self.position.x += cam_mov
