extends Area2D
class_name 类_伤害盒组件

signal 信号_受到伤害(碰撞盒:类_碰撞盒组件)


func _on_area_entered(area: Area2D) -> void:
	if area is 类_碰撞盒组件:
		信号_受到伤害.emit(area)
		
