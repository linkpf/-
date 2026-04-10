extends Camera2D

func _process(delta: float) -> void:
	if is_instance_valid(全局.角色):
		global_position.x = clamp(全局.角色.global_position.x,-400,400)
		global_position.y = clamp(全局.角色.global_position.y,-200,200)
