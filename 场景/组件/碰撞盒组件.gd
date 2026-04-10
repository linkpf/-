extends Area2D
class_name 类_碰撞盒组件

signal 信号_触发碰撞(伤害盒:类_伤害盒组件)

var 伤害 = 1.0
var 触发暴击 = false
var 击退力 = 0.0
var 来源 : Node2D

func 启用() -> void:
	set_deferred("monitoring",true)
	set_deferred("monitorable",true)

func 停用() -> void:
	set_deferred("monitoring",false)
	set_deferred("monitorable",false)


func 设置(设置伤害:float,设置暴击:bool,设置击退力:float,设置来源:Node2D) -> void:
	self.伤害 = 设置伤害
	self.击退力 = 设置击退力
	self.触发暴击 = 设置暴击
	self.来源 = 设置来源


func _on_area_entered(area: Area2D) -> void:
	print(">>> 碰撞盒检测到区域进入")
	if area is 类_伤害盒组件:
		信号_触发碰撞.emit(area)
		print("碰撞"+area.owner.name)
	else:
		print("✗ 不是伤害盒组件，实际类型: ", area.get_class())
