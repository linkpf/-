extends 类_单位
class_name 类_角色


@export var 冲刺时长  : = 0.5
@export var 冲刺CD  : = 1.0
@export var 冲刺速度倍率  : = 2.5
@onready var 计时_冲刺时长: Timer = $计时_冲刺时长
@onready var 计时_冲刺CD: Timer = $计时_冲刺CD
@onready var 碰撞检测: CollisionShape2D = $碰撞检测
@onready var 轨迹: 类_轨迹 = %轨迹
@onready var 法宝容器: 类_法宝容器 = $法宝容器

var 当前法宝 : Array[类_法宝]=[]

var 移动方向:Vector2
var 判断_冲刺状态 : = false


func _ready() -> void:
	super._ready()
	全局.角色 = self
	计时_冲刺时长.wait_time = 冲刺时长
	计时_冲刺CD.wait_time = 冲刺CD
	添加法宝(preload("uid://cix04uqewq46a"))




func _process(delta: float) -> void:
	if 全局.游戏暂停 : return
	移动方向 = Input.get_vector("向左移动","向右移动","向上移动","向下移动")
	var 移动速度:=移动方向 * 属性.速度
	if 判断_冲刺状态:
		移动速度 *= 冲刺速度倍率
	position += 移动速度*delta
	position.x = clamp(position.x,-1000,1000)
	position.y = clamp(position.y,-500,500)
	
	if 可以冲刺():
		冲刺()
	
	播放动画()
	更新方向()

func 添加法宝(数据:类_物品法宝) -> void:
	var 法宝:=数据.场景.instantiate() as 类_法宝
	add_child(法宝)
	法宝.设置法宝(	数据)
	当前法宝.append(法宝)
	法宝容器.更新_法宝_位置(当前法宝)
	

func 播放动画() -> void:
	if 移动方向.length() > 0:
		动画.play("移动")
	else :
		动画.play("待机")

func 更新方向() -> void:
	if 移动方向 == Vector2.ZERO:
		return
	if 移动方向.x >= 0.1:
		视觉效果.scale = Vector2(-0.5,0.5)
	else :
		视觉效果.scale = Vector2(0.5,0.5)


func 冲刺() -> void:
	判断_冲刺状态 = true
	计时_冲刺时长.start()
	轨迹.开始_轨迹()
	视觉效果.modulate.a = 0.5
	碰撞检测.set_deferred("disabled",true)

func 可以冲刺() -> bool:
	return not 判断_冲刺状态 and\
	计时_冲刺CD.is_stopped() and\
	Input.is_action_just_pressed("冲刺") and\
	移动方向 != Vector2.ZERO
	
func 判断_面向右() -> bool:
	return 视觉效果.scale.x * 角色精灵.scale.x <0



func _on_计时_冲刺时长_timeout() -> void:
	判断_冲刺状态 = false
	视觉效果.modulate.a = 1.0
	移动方向=Vector2.ZERO
	碰撞检测.set_deferred("disabled",false)
	计时_冲刺CD.start()
	print("冲刺时长结束")
	pass # Replace with function body.


func _on_计时_冲刺cd_timeout() -> void:
	print("冲刺CD结束")
	pass # Replace with function body.
