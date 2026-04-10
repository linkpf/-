extends 类_法宝行为
class_name 类_近战行为

@export var 碰撞盒:类_碰撞盒组件

func 执行攻击() -> void:
	法宝.攻击中 = true
	var 补间动画 := create_tween()
	var 后坐力终点坐标 :=Vector2(法宝.攻击初始位置.x-法宝.数据.属性.后坐力,法宝.攻击初始位置.y)
	补间动画.tween_property(法宝.精灵,"position",后坐力终点坐标,法宝.数据.属性.后坐力_持续时间)
	
	碰撞盒.启用()
	碰撞盒.设置(获取伤害值(),是否暴击,法宝.数据.属性.击退,法宝.get_parent())
	
	var 攻击终点坐标:= Vector2(法宝.攻击初始位置.x + 法宝.数据.属性.射程,法宝.攻击初始位置.y)
	补间动画.tween_property(法宝.精灵,"position",攻击终点坐标,法宝.数据.属性.攻击_持续时间)
	
	补间动画.tween_property(法宝.精灵,"position",法宝.攻击初始位置,法宝.数据.属性.返回_持续时间)
	补间动画.finished.connect(func():
		碰撞盒.停用()
		法宝.攻击中 = false
		是否暴击 = false
	)
