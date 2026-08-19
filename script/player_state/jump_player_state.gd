class_name JumpPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.velocity.y = player.JUMP_VELOCITY
	var player_move_input := player.get_move_input()
	player.locked_velocity = Vector3(player_move_input.x, 0, player_move_input.z) * player.speed

func pre_update(player: Player) -> void:
	player.change_state_to(PlayerState.FALL)

func update(player: Player, delta: float) -> void:
	player.velocity.x = player.locked_velocity.x
	player.velocity.z = player.locked_velocity.z
	player.velocity += player.get_gravity() * delta
	player.move_and_slide()
	# var direction := player.get_move_input()
	# player.update_velocity_using_direction(direction)

	# player.move_and_slide()
	# player.turn_to(direction)
