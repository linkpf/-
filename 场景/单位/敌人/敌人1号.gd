extends 类_单位
class_name 类_敌人

@onready var 视野区域: Area2D = $视野区域

@export var 拥挤偏移 : = 20.0
@onready var 计时器_击退: Timer = $计时器_击退

var 可以移动 := true
var 击退方向 : Vector2
var 击退距离 :float


func _process(delta: float) -> void:
	if 全局.游戏暂停 : return
	if not 可以移动:
		return
	if not 可以追击玩家():
		return
	position += (追击方向()+击退方向*击退距离) * 属性.速度 * delta#触发击退时,击退方向为反方向,击退速度为移动速度,距离为击退力在X秒(计时器重置cd)*移动速度
	更新方向()



func 追击方向() -> Vector2:
	if not is_instance_valid(全局.角色):
		return Vector2.ZERO
	var 追击玩家方向 : = global_position.direction_to(全局.角色.global_position)
	for 检测点:Node2D in 视野区域.get_overlapping_areas(): #  检测area2d相交区域
		if 检测点 != self and 检测点.is_inside_tree():
			var 同类距离 := global_position - 检测点.global_position
			追击玩家方向 += 拥挤偏移 * 同类距离.normalized() / 同类距离.length()
	return 追击玩家方向
	
func 更新方向() -> void:
	if not is_instance_valid(全局.角色):
		return
	var 角色位置 := 全局.角色.global_position.x
	var 向右移动 := global_position.x<角色位置
	视觉效果.scale.x = -0.5 if 向右移动 else  0.5


func 可以追击玩家() -> bool:
	return is_instance_valid(全局.角色) and\
	global_position.distance_to(全局.角色.global_position)>60 

func 应用_击退(方向:Vector2,距离:float) -> void:
	击退方向 = 方向
	击退距离 = 距离
	if 计时器_击退.time_left > 0:
		计时器_击退.stop()
		重置_击退()
	计时器_击退.start()


func 重置_击退() -> void:
	击退方向 = Vector2.ZERO
	击退距离 = 0.0

func 销毁() ->void:
	可以移动 = false
	动画.play("死亡")
	await 动画.animation_finished
	queue_free()


func _on_计时器_击退_timeout() -> void:
	重置_击退()

func _on_伤害盒组件_信号_受到伤害(碰撞盒: 类_碰撞盒组件) -> void:
	super._on_伤害盒组件_信号_受到伤害(碰撞盒)
	if  碰撞盒.击退力>0:
		var 方向 := 碰撞盒.来源.global_position.direction_to(global_position)
		应用_击退(方向,碰撞盒.击退力)
