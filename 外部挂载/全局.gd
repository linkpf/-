extends Node

signal _on_信号_阻挡_飘字(单位:Node2D)
signal _on_信号_伤害_飘字(单位:Node2D,碰撞盒:类_碰撞盒组件)

const 闪光 = preload("res://特效/闪光.tres")
const 飘字_场景 = preload("res://场景/UI/飘字/飘字.tscn")
enum 品质{
	普通,
	稀有,
	传承,
	神器
}

var 角色:类_角色
var 游戏暂停:=false
var 选中角色:String
var 角色数据:类_单位属性

#func _process(delta: float) -> void:
	#if not Input.is_action_just_pressed("暂停"):
		#return
	#else:
		#if 游戏暂停:
			#游戏暂停 = false
		#else:
			#游戏暂停 = true

func 阻挡判定(几率:float) -> bool:
	var 随机值:= randf_range(0,1.0)
	if 随机值<几率:
		return true
	return false
