class_name Player
extends CharacterBody3D


@onready var camera: Camera3D = $SpringArm3D/Camera3D
@onready var animation_player: AnimationPlayer = $mesh/AnimationPlayer
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var roll_duration: float = $mesh/AnimationPlayer.get_animation("landing_roll").length

@export var speed := 5.0
@export var player_turn_speed := .25

var previous_lean := 0.0
const JUMP_VELOCITY = 8.0
## Default speed used to blend animations.
const BLEND_SPEED := 0.2

## The current state that our player is in.
var state: BasePlayerState = PlayerState.IDLE
## Speed that the player is considered "running".
var run_speed := 0.7
## Horizontal velocity locked in at the moment of jumping.
var locked_velocity := Vector3.ZERO

func _ready() -> void:
	state.enter(self)

func _process(_delta: float) -> void:
	# print(1/delta)
	pass

## since we reassign state, the first line could be 1 state and the next be another state in the same frame.
func _physics_process(delta: float) -> void:
	print(state.get_script().get_global_name())
	state.pre_update(self)
	state.update(self, delta)

func change_state_to(next_state: BasePlayerState) -> void:
	state.exit(self)
	state = next_state
	state.enter(self)

func turn_to(direction: Vector3) -> void:
	if direction:
		var yaw := atan2(-direction.x, -direction.z)
		yaw = lerp_angle(rotation.y, yaw, player_turn_speed)
		rotation.y = yaw


## Reads the directional movement input for the player,
## adjusts it based on the camera, and returns it.
func get_move_input() -> Vector3:
	var input_dir := Input.get_vector("player_move_left", "player_move_right", "player_move_forward", "player_move_backward")
	var direction := (camera.global_basis * Vector3(input_dir.x, 0, input_dir.y))
	direction = Vector3(direction.x, 0, direction.z).normalized() * input_dir.length()
	return direction

## Returns the player's current speed.
func get_current_speed() -> float:
	return velocity.length()

## Applies velocity based on directional movement input.
func update_velocity_using_direction(direction: Vector3) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
