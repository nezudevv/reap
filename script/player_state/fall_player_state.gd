class_name FallPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "fall")
	var player_move_input := player.get_move_input()
	player.locked_velocity = Vector3(player_move_input.x, 0, player_move_input.z) * player.speed

func pre_update(player: Player) -> void:
	if player.is_on_floor():
		player.change_state_to(PlayerState.IDLE)

func update(player: Player, delta: float) -> void:
	player.velocity.x = player.locked_velocity.x
	player.velocity.z = player.locked_velocity.z
	player.velocity += player.get_gravity() * delta
	player.move_and_slide()
