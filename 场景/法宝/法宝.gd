extends Node2D
class_name 类_法宝		#法宝的通用信息,包括索敌,冷却,攻击状态,攻击距离...

@onready var 精灵: Sprite2D = $精灵
@onready var 碰撞形状: CollisionShape2D = $检测/碰撞形状
@onready var 计时_冷却: Timer = $计时_冷却
@onready var 法宝行为: 类_法宝行为 = $法宝行为

var 数据: 类_物品法宝
var 攻击中:= false
var 攻击初始位置:Vector2
var 目标组:Array[类_敌人]
var 最近目标:类_敌人
var 旋转角度:float

func _ready() -> void:
	攻击初始位置 = 精灵.position

func _process(delta: float) -> void:
	if 全局.游戏暂停 : return
	if not 攻击中:
		if 目标组.size() >0:
			更新_最近目标()
		else :
			最近目标 = null
	旋转角度_目标()
	更新_视觉()
	
	if 法宝可用():
		使用法宝()


func 设置法宝(法宝数据:类_物品法宝) -> void:
	self.数据 = 法宝数据
	碰撞形状.shape.radius = 数据.属性.射程

func 使用法宝() ->void:
	计算偏移()
	法宝行为.执行攻击()
	计时_冷却.wait_time = 数据.属性.冷却
	计时_冷却.start()


func 旋转角度_目标() ->void:
	if 攻击中:
		rotation = 获取自定义旋转角度_目标()
	else:
		rotation = 获取旋转角度_目标()

func 获取自定义旋转角度_目标() ->float:
	if not 最近目标 or not is_instance_valid(最近目标):
		return 旋转角度
	var 旋转:=global_position.direction_to(最近目标.global_position).angle()
	return 旋转+旋转角度


func 获取旋转角度_目标() ->float:
	if 目标组.size() == 0:
		return 获取待机角度()
	var 旋转:=global_position.direction_to(最近目标.global_position).angle()
	return 旋转

func 更新_最近目标() -> void:
	最近目标 = 获取最近目标()

func 获取待机角度() -> float:
	if not 全局.角色 or not is_instance_valid(全局.角色):
		return 0
	if 全局.角色.判断_面向右():
		return 0
	else :
		return PI

func 更新_视觉() -> void:
	if abs(rotation) > PI/2:
		精灵.scale.y=-0.5
	else:
		精灵.scale.y=0.5

func 计算偏移() -> void:
	旋转角度 += randf_range(-1+数据.属性.精确度,1-数据.属性.精确度)
	rotation += 旋转角度




func 获取最近目标() -> Node2D:
	if 目标组.size() == 0:
		return
	var 最近敌人 := 目标组[0]
	var 最近距离 := global_position.distance_to(最近敌人.global_position)#初始化定义最近目标,作为后续比对的初值

#自写循环检测,遍历目标数组,与当前[最近距离]比较;如果距离更近则替换原有[最近距离]
	#for i in 目标组:
		#if 目标组[i].global_position.distance_to(self.global_position) < 最近距离:
			#最近敌人 = 目标组[i] 
			#最近距离 = 目标组[i].global_position.distance_to(self.global_position)
#
	#return 最近敌人

	for i in range(1,目标组.size()):
		var 目标:类_敌人 = 目标组[i]
		var 距离:=global_position.distance_to(目标.global_position)
		if 距离<最近距离:
			最近敌人 = 目标
			最近距离 = 距离
	return 最近敌人

	

func 法宝可用() ->bool:
	return 计时_冷却.is_stopped() and 最近目标


func _on_检测_area_entered(检测点:Area2D) -> void:
	#if 检测点.owner is 类_敌人:
		#目标组.push_back(检测点.owner as 类_敌人)
	目标组.push_back(检测点)

func _on_检测_area_exited(检测点:Area2D) -> void:
	#if 检测点.owner is 类_敌人:
		#目标组.erase(检测点.owner as 类_敌人)
		目标组.erase(检测点)
		if 目标组.size()==0:
			最近目标 = null
