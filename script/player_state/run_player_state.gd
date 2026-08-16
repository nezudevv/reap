class_name RunPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "run")

func pre_update(player: Player) -> void:
	var current_speed := player.get_current_speed()

	if Input.is_action_just_pressed("player_jump"):
		player.change_state_to(PlayerState.JUMP)
	elif not player.is_on_floor():
		player.change_state_to(PlayerState.FALL)
	elif current_speed == 0:
		player.change_state_to(PlayerState.IDLE)
	elif current_speed < player.run_speed:
		player.change_state_to(PlayerState.WALK)

func update(player: Player, _delta: float) -> void:
	var direction := player.get_move_input()
	player.update_velocity_using_direction(direction)

	player.move_and_slide()
	player.turn_to(direction)

	var lean := direction.dot(player.global_basis.x)
	player.previous_lean = lerpf(player.previous_lean, lean, 0.3)
	player.animation_tree.set("parameters/run_lean/add_amount", player.previous_lean)
