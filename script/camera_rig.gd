extends SpringArm3D

@onready var camera: Camera3D = $Camera3D
@onready var player: Node3D = get_parent()
var camera_rig_height: Vector3 = position


@export var turn_rate := 200
@export var mouse_sensitivity := .7
@export var clamp_min := -70
@export var clamp_max := 50

var mouse_input: Vector2 = Vector2()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var look_input := Input.get_vector("player_camera_right", "player_camera_left", "player_camera_down", "player_camera_up",)
	look_input = turn_rate * look_input * delta
	look_input += mouse_input
	mouse_input = Vector2(0,0)

	rotation_degrees.x += look_input.y
	rotation_degrees.y += look_input.x
	rotation_degrees.x = clampf(rotation_degrees.x, clamp_min, clamp_max)

func _physics_process(_delta: float) -> void:
	position = player.position + camera_rig_height

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		mouse_input = -event.relative * mouse_sensitivity
