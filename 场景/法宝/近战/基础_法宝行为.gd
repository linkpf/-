extends Node2D
class_name 类_法宝行为

@export var 法宝:类_法宝
var 是否暴击 := false

func 执行攻击() -> void:
	pass

func 获取伤害值() -> float:
	var 伤害值 := 法宝.数据.属性.基础伤害 + 全局.角色.属性.伤害
	var 暴击率 := 法宝.数据.属性.暴击率
	if randf()<暴击率:
		是否暴击 = true
		伤害值 = ceil(伤害值*法宝.数据.属性.暴击伤害)
	return 伤害值
