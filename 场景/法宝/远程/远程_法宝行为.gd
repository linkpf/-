extends 类_法宝行为
class_name 类_远程行为

@onready var 枪口: Marker2D = %枪口

func 执行攻击() -> void:
	法宝.攻击中 = true
	创建_投射物()

	
	var 补间动画 := create_tween()
	var 攻击初始位置 := Vector2(法宝.攻击初始位置.x-法宝.数据.属性.后坐力,法宝.攻击初始位置.y)
	补间动画.tween_property(法宝.精灵,"position",攻击初始位置,法宝.数据.属性.后坐力_持续时间/2)
	补间动画.tween_property(法宝.精灵,"position",法宝.攻击初始位置,法宝.数据.属性.后坐力_持续时间/2)
	
	await 补间动画.finished
	法宝.攻击中 = false
	是否暴击=false

func 创建_投射物() -> void:
	var 实例:=法宝.数据.属性.远程_场景.instantiate() as 类_投射物
	get_tree().root.add_child(实例)
	实例.global_position = 枪口.global_position
	
	var 速度:= Vector2.RIGHT.rotated(法宝.rotation) * 法宝.数据.属性.远程_射速
	实例.设置_投射物(速度,获取伤害值(),是否暴击,法宝.数据.属性.击退,法宝.get_parent(),法宝.数据.属性.远程_穿透)
	print(实例.碰撞盒.collision_layer,实例.碰撞盒.collision_mask)
