extends Node
@onready var alarm_layer: CanvasLayer = $"../AlarmEvent"
@onready var alarmplayer: AudioStreamPlayer2D = $"../alarmplayer"
@onready var darkness_layer: CanvasModulate = $"../DarknessEvent"
@onready var event_label: Label = $"../UIElements/Labels/EventLabel"
@onready var timer: Timer = $"../level1/Timer"
@onready var camera_2d: Camera2D = $"../Camera2D"
@onready var crying_a1: AudioStreamPlayer2D = $"../CryingEvent/AudioStreamPlayer2D"
@onready var crying_a2: AudioStreamPlayer2D = $"../CryingEvent/AudioStreamPlayer2D2"
@onready var crying_a3: AudioStreamPlayer2D = $"../CryingEvent/AudioStreamPlayer2D3"
@onready var crying_a4: AudioStreamPlayer2D = $"../CryingEvent/AudioStreamPlayer2D4"
@onready var room: TileMapLayer = $"../level1/room"
@onready var crank_ele: Timer = $"../CrankEle"
@onready var crank_player: AudioStreamPlayer2D = $"../crank player"


var events_lst = [
	"Alarm",
	"Darkness",
	"Time Split",
	"Slow Camera",
	"Fast Camera",
	"Crying Brothers",
	"Skewed Camera",
	"Nausea",
	"Crank To 11"
]
var rand_event = randi_range(1, events_lst.size()) - 1
var event = events_lst[rand_event]

var is_alarm_active = false

func _ready():
	activate_event(event)

func activate_event(event):
	event_label.text = "Event: " + event
	if event == "Alarm":
		alarmplayer.play()
	elif event == "Darkness":
		darkness_layer.visible = true
	elif event == "Time Split":
		timer.start(timer.time_left * 0.5)
	elif event == "Slow Camera":
		camera_2d.event_cam_slow(0.5)
	elif event == "Fast Camera":
		camera_2d.event_cam_fast(20)
	elif event == "Crying Brothers":
		crying_a1.play()
		crying_a2.play()
		crying_a3.play()
		crying_a4.play()
	elif event == "Skewed Camera":
		camera_2d.rotation_degrees = randi_range(-360, 360)
	elif event == "Nausea":
		camera_2d.zoom = Vector2(10.0, 10.0)
	elif event == "Crank To 11":
		timer.start(11)
		crank_to_ele()

func alarm_event() -> void:
	if is_alarm_active == true:
		return
	is_alarm_active = true
	alarm_layer.visible = true
	await get_tree().create_timer(1.0).timeout
	alarm_layer.visible = false
	await get_tree().create_timer(1.0).timeout
	is_alarm_active = false

var cam_crank = 5
func crank_up():
	camera_2d.rotation_degrees += 20
	cam_crank += 5
	camera_2d.event_cam_fast(cam_crank)
	alarmplayer.play()
	alarm_event()
	
func crank_to_ele():
	crank_player.play()
	var track = 11
	while track != 0:
		crank_ele.start(1)
		await crank_ele.timeout
		crank_up()
		track -= 1

func _process(delta: float) -> void:
	if event == "Alarm":
		alarm_event()
	elif event == "Nausea":
		camera_2d.rotation_degrees += 2
	else:
		return
