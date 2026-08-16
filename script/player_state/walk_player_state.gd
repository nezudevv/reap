class_name WalkPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "walk")

func pre_update(player: Player) -> void:
	var current_speed := player.get_current_speed()
	if current_speed == 0:
		player.change_state_to(PlayerState.IDLE)
	elif current_speed > player.run_speed:
		player.change_state_to(PlayerState.RUN)
	elif Input.is_action_just_pressed("player_jump"):
		player.change_state_to(PlayerState.JUMP)

## Called for every physics frame that we're in this state.
func update(player: Player, _delta: float) -> void:
	var direction := player.get_move_input()
	player.update_velocity_using_direction(direction)

	player.move_and_slide()
	player.turn_to(direction)

	var walk_speed := lerpf(0.5, 1.75, player.get_current_speed() / player.run_speed)
	player.animation_tree.set("parameters/walk_speed/scale", walk_speed)
