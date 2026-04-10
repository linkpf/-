extends Node2D
class_name 类_法宝容器

@onready var 法宝数量1: Node2D = $法宝数量1
@onready var 法宝数量2: Node2D = $法宝数量2
@onready var 法宝数量3: Node2D = $法宝数量3
@onready var 法宝数量4: Node2D = $法宝数量4

func 更新_法宝_位置(法宝:Array[类_法宝]) -> void:
	var 数量:=法宝.size()
	var 法宝位置组:Node2D
	match 数量:
		1:法宝位置组=法宝数量1
		2:法宝位置组=法宝数量2
		3:法宝位置组=法宝数量3
		4:法宝位置组=法宝数量4
	
	var 标记位置:= 法宝位置组.get_children()
	if 标记位置.size() != 数量:
		return
	
	for i in 数量:
		法宝[i].global_position = 标记位置[i].global_position
	#var 标记位置:=法宝数量4.get_children()
	#for i in 数量:
		#法宝[i].global_position = 标记位置[i].global_position
