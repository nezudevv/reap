class_name RollPlayerState
extends BasePlayerState

var roll_timer: float = 0.0

func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "roll")
	var player_move_input := player.get_move_input()
	player.locked_velocity = Vector3(player_move_input.x, 0, player_move_input.z) * player.speed
	roll_timer = player.roll_duration

func pre_update(player: Player) -> void:
	var player_move_input := player.get_move_input()
	roll_timer -= player.get_physics_process_delta_time()
	if roll_timer > 0.0:
		if not player.is_on_floor():
			player.change_state_to(PlayerState.FALL)
		return

	if not player.is_on_floor():
		player.change_state_to(PlayerState.FALL)
	elif Input.is_action_just_pressed("player_jump"):
		player.change_state_to(PlayerState.JUMP)
	elif player_move_input.length() == 0.0:
		player.change_state_to(PlayerState.IDLE)
	elif player_move_input.length() < player.run_speed:
		player.change_state_to(PlayerState.WALK)
	elif player_move_input.length() >= player.run_speed:
		player.change_state_to(PlayerState.RUN)

func update(player: Player, delta: float) -> void:
	player.velocity.x = player.locked_velocity.x
	player.velocity.z = player.locked_velocity.z
	player.velocity += player.get_gravity() * delta
	player.move_and_slide()
