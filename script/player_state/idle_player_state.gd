class_name IdlePlayerState
extends BasePlayerState


func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "idle")

func pre_update(player: Player) -> void:
	var player_move_input := player.get_move_input()

	if not player.is_on_floor():
		player.change_state_to(PlayerState.FALL)
	elif player_move_input.length() > 0.0:
		player.change_state_to(PlayerState.WALK)
	elif player_move_input.length() >= player.run_speed:
		player.change_state_to(PlayerState.RUN)
	elif Input.is_action_just_pressed("player_jump"):
		player.change_state_to(PlayerState.JUMP)

func update(player: Player, _delta: float) -> void:
	var direction := player.get_move_input()
	player.update_velocity_using_direction(direction)

	player.move_and_slide()
