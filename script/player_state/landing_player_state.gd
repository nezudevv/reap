class_name LandingPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	print("helllo?")
	player.animation_tree.set("parameters/movement/transition_request", "landing")

func pre_update(player: Player) -> void:
	var player_move_input := player.get_move_input()

	if Input.is_action_just_pressed("player_jump"):
		player.change_state_to(PlayerState.JUMP)
	elif not player.is_on_floor():
		player.change_state_to(PlayerState.FALL)
	elif player_move_input.length() == 0.0:
		player.change_state_to(PlayerState.IDLE)
	elif player_move_input.length() < player.run_speed:
		player.change_state_to(PlayerState.WALK)
	elif player_move_input.length() >= player.run_speed:
		player.change_state_to(PlayerState.RUN)
