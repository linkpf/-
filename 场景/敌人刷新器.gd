extends Node2D
class_name 类_敌人刷新器

@export var 刷新区域大小 :=Vector2(1000,500)
@export var 波次数据:Array[类_刷新_基础数据]
@export var 敌人集合:Array[类_单位属性]


@onready var 计时器_敌人刷新: Timer = $计时器_敌人刷新
@onready var 计时器_波次刷新: Timer = $计时器_波次刷新

var 波次序号:=1
var 当前波次数据:类_刷新_基础数据
var 刷新敌人: Array[类_敌人] = []

func _ready() -> void:
	启用_波次()

func 获取波次数据() -> 类_刷新_基础数据:
	for 波次 in 波次数据:
		if 波次 and 波次.有效波次序号(波次序号):
			return 波次
	return null

func 启用_波次() -> void:
	当前波次数据 = 获取波次数据()
	if not 当前波次数据:#容错处理
		printerr("无有效波次数据")
		计时器_敌人刷新.stop()
		计时器_波次刷新.stop()
		return
	
	计时器_波次刷新.wait_time = 当前波次数据.波次时间		#初始化计时器
	计时器_波次刷新.start()
	设置_计时器_敌人刷新()

func 设置_计时器_敌人刷新() -> void:
	match 当前波次数据.刷新类型:
		类_刷新_基础数据.生成类型.固定:
			计时器_敌人刷新.wait_time = 当前波次数据.固定_生成时间
		类_刷新_基础数据.生成类型.随机:
			计时器_敌人刷新.wait_time = randf_range(当前波次数据.最小_生成时间,当前波次数据.最大_生成时间)
	if 计时器_敌人刷新.is_stopped():
		计时器_敌人刷新.start()

func 获取随机生成位置() -> Vector2:
	var 随机点_x := randf_range(-刷新区域大小.x,刷新区域大小.x)
	var 随机点_y := randf_range(-刷新区域大小.y,刷新区域大小.y)
	return Vector2(随机点_x,随机点_y)
	



func 生成敌人() -> void:
	var 敌人_场景:=当前波次数据.获取随机单位() as PackedScene
	if 敌人_场景:
		var 敌人_位置: = 获取随机生成位置()
		var 敌人_实例: = 敌人_场景.instantiate() as 类_敌人
		敌人_实例.global_position=敌人_位置
		get_parent().add_child(敌人_实例)
		刷新敌人.append(敌人_实例)
	
	设置_计时器_敌人刷新()

func 更新_敌人_新波次() -> void:
	for 敌人属性:类_单位属性 in 敌人集合:
		敌人属性.生命 += 敌人属性.生命恢复_波次
		敌人属性.伤害 += 敌人属性.伤害增加_波次

func 清除敌人() -> void:
	if 刷新敌人.size() > 0:
		for 敌人:类_敌人 in 刷新敌人:
			if  is_instance_valid(敌人):
				敌人.销毁()
	
	刷新敌人.clear()


func 获取波次序号() -> String:
	return "波次%s" % 波次序号

func 获取波次剩余时间() -> String:
	return str(max(0,int(计时器_波次刷新.time_left)))


func _on_计时器_敌人刷新_timeout() -> void:
	if not 当前波次数据 or 计时器_波次刷新.is_stopped():
		计时器_敌人刷新.stop()
		return
	生成敌人()


func _on_计时器_波次刷新_timeout() -> void:
	全局.游戏暂停 = true
	计时器_敌人刷新.stop()
	清除敌人()
	更新_敌人_新波次()
