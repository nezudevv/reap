class_name WalkPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "walk")

func pre_update(player: Player) -> void:
	var player_move_input := player.get_move_input()

	if player_move_input.length() == 0.0:
		player.change_state_to(PlayerState.IDLE)
	elif player_move_input.length() >= player.run_speed:
		player.change_state_to(PlayerState.RUN)
	elif Input.is_action_just_pressed("player_jump"):
		player.change_state_to(PlayerState.JUMP)

func update(player: Player, _delta: float) -> void:
	var player_move_input := player.get_move_input()
	player.update_velocity_using_direction(player_move_input)

	player.move_and_slide()
	player.turn_to(player_move_input)

	var walk_speed := lerpf(0.1, 0.35, player.get_current_speed() / player.run_speed)
	player.animation_tree.set("parameters/walk_speed/scale", walk_speed)
