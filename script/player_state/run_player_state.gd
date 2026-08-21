class_name RunPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "run")

func pre_update(player: Player) -> void:
	var player_move_input := player.get_move_input()

	if Input.is_action_just_pressed("player_jump"):
		player.change_state_to(PlayerState.JUMP)
	elif Input.is_action_just_pressed("roll"):
		player.change_state_to(PlayerState.ROLL)
	elif not player.is_on_floor():
		player.change_state_to(PlayerState.FALL)
	elif player_move_input.length() == 0.0:
		player.change_state_to(PlayerState.IDLE)
	elif player_move_input.length() < player.run_speed:
		player.change_state_to(PlayerState.WALK)

func update(player: Player, _delta: float) -> void:
	var direction := player.get_move_input()
	player.update_velocity_using_direction(direction)

	player.move_and_slide()
	player.turn_to(direction)

	var lean := direction.dot(player.global_basis.x)
	player.previous_lean = lerpf(player.previous_lean, lean, 0.3)
	player.animation_tree.set("parameters/run_lean/add_amount", player.previous_lean)
