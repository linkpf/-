extends Node2D
class_name 射击行为

@export var 敌人:类_敌人
@export var 开火位置:Marker2D
@export var 攻击冷却:=3.0
@export var 弹道数量:=3
@export var 弹道角度:=45
@export var 子弹场景:PackedScene
@export var 子弹射速:=400
@export var 子弹穿透:=0

var 当前冷却 := 0.0

func _ready() -> void:
	当前冷却 = 攻击冷却


func _process(delta: float) -> void:
	if 全局.游戏暂停 : return
	if 敌人 == null:
		return
	if 当前冷却 > 0:
		当前冷却 -= delta
	else:
		射击()
		当前冷却 = 攻击冷却


func 射击() -> void:
	if not is_instance_valid(全局.角色):
		return
	# 添加调试信息
	print("开火位置: ", 开火位置.global_position)
	print("玩家位置: ", 全局.角色.global_position)
	
	敌人.可以移动 = false
	var 射击方向:= 开火位置.global_position.direction_to(全局.角色.global_position)
	# 添加调试信息
	print("射击方向: ", 射击方向)
	print("射击方向角度: ", rad_to_deg(射击方向.angle()))
	var 调试线 = Line2D.new()
	调试线.points = [开火位置.global_position, 开火位置.global_position + 射击方向 * 500]
	调试线.width = 3
	调试线.default_color = Color.GREEN
	get_tree().root.add_child(调试线)
	get_tree().create_timer(2.0).timeout.connect(调试线.queue_free)
	
	var 初始射击角度 := -弹道角度/2.0 #看教程的时候漏了负号,找偏移原因找了1小时,煞笔deepseek居然也没看出来偏移原因
	var 射击角度步长 = 弹道角度/float(弹道数量-1) if 弹道数量>1 else 0.0
	for i in range(弹道数量):
		var 子弹:= 子弹场景.instantiate() as 类_投射物
		get_tree().root.add_child(子弹)
		子弹.global_position = 开火位置.global_position
		var 旋转角度 := 射击方向.rotated(deg_to_rad(初始射击角度+射击角度步长*i))#range从0开始,第1个i是0,不需要再-1
		var 射速 := 旋转角度*子弹射速
		子弹.设置_投射物(射速,敌人.属性.伤害,false,0,敌人,子弹穿透)
	await get_tree().create_timer(1).timeout
	敌人.可以移动 = true
