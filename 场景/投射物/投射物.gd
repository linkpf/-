extends Node2D
class_name 类_投射物

@export var 碰撞盒:类_碰撞盒组件

var 方向:Vector2
var 穿透:int = 0

func _process(delta: float) -> void:
	if 全局.游戏暂停 : return
	position += 方向*delta



func 设置_投射物(射击方向:Vector2,伤害:float,暴击:bool,击退力:float,来源:Node2D,射击穿透:int) -> void:
	self.方向 = 射击方向
	self.穿透 = 射击穿透
	rotation = 方向.angle()
	if 碰撞盒:
		碰撞盒.设置(伤害,暴击,击退力,来源)


func _on_可见屏幕通知器_screen_exited() -> void:#弹道离开屏幕,触发删除指令
	queue_free()


func _on_类_碰撞盒组件_信号_触发碰撞(伤害盒: 类_伤害盒组件) -> void:
	print("信号_触发碰撞")
	queue_free()


func _on_类_碰撞盒组件_area_entered(area: Area2D) -> void:
	if 穿透 ==0:
		queue_free()
	else:
		穿透 -= 1
