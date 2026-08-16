class_name JumpPlayerState
extends BasePlayerState

func enter(player: Player) -> void:
	player.velocity.y = player.JUMP_VELOCITY

## Called when we exit a state.
func exit(_player: Player) -> void:
	pass

func pre_update(player: Player) -> void:
	player.change_state_to(PlayerState.FALL)

## Called for every physics frame that we're in this state.
func update(_player: Player, _delta: float) -> void:
	pass
