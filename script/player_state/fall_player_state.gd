class_name FallPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "fall")

## Called when we exit a state.
func exit(_player: Player) -> void:
	pass

func pre_update(player: Player) -> void:
	if player.is_on_floor():
		player.change_state_to(PlayerState.IDLE)

## Called for every physics frame that we're in this state.
func update(player: Player, delta: float) -> void:
	# var direction := player.get_move_input()
	## Add the gravity.
	player.velocity += player.get_gravity() * delta
	player.move_and_slide()
	# player.turn_to(direction)
