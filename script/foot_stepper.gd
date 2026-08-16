extends AudioStreamPlayer3D

@onready var character: CharacterBody3D = get_parent()
@export var floor_ray: RayCast3D

func play_footstep() -> void:
	if not character.is_on_floor():
		return

	if floor_ray == null:
		push_warning("floor_ray not assigned in the inspector!")
		return

	floor_ray.force_raycast_update()

	if not floor_ray.is_colliding():
		return

	var collider := floor_ray.get_collider()
	if collider is MaterialSound:
		var info := collider as MaterialSound
		stream = info.footstep_sounds
		play()
