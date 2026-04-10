extends Node2D
class_name 战斗场景

@export var 飘字颜色_标准:Color
@export var 飘字颜色_阻挡:Color
@export var 飘字颜色_暴击:Color
@export var 飘字颜色_回复:Color
@onready var 波次序号: Label = %波次序号
@onready var 波次剩余时间: Label = %波次剩余时间
@onready var 敌人刷新器: 类_敌人刷新器 = $敌人刷新器

func _ready() -> void:
	# 动态创建玩家角色
	创建玩家角色()
	
	全局._on_信号_阻挡_飘字.connect(_on_信号_阻挡_飘字)
	全局._on_信号_伤害_飘字.connect(_on_信号_伤害_飘字)

func 创建玩家角色():
	# 根据主界面选择的角色创建对应的玩家实例
	var 角色场景
	match 全局.选中角色:
		"兔兔":
			角色场景 = preload("res://场景/单位/玩家/玩家（兔兔）.tscn")
		"圆球1号":
			角色场景 = preload("res://场景/单位/玩家/玩家（圆球1号）.tscn")
		"格斗家":
			角色场景 = preload("res://场景/单位/玩家/玩家（格斗者）.tscn")
		"狂战士":
			角色场景 = preload("res://场景/单位/玩家/玩家（狂战士）.tscn")
		"瓜皮":
			角色场景 = preload("res://场景/单位/玩家/玩家（瓜皮）.tscn")
		_:
			# 默认使用圆球1号
			角色场景 = preload("res://场景/单位/玩家/玩家（圆球1号）.tscn")
	
	# 实例化玩家角色
	var 玩家实例 = 角色场景.instantiate()
	add_child(玩家实例)
	
	# 从配置表获取角色属性
	var 配置 = 配置表管理器.获取主角配置(全局.选中角色)
	if 配置:
		# 更新角色属性
		玩家实例.属性.生命 = 配置["生命"]
		玩家实例.属性.生命恢复_波次 = 配置["生命恢复_波次"]
		玩家实例.属性.伤害 = 配置["伤害"]
		玩家实例.属性.伤害增加_波次 = 配置["伤害增加_波次"]
		玩家实例.属性.速度 = 配置["速度"]
		玩家实例.属性.幸运 = 配置["幸运"]
		玩家实例.属性.阻挡概率 = 配置["阻挡概率"]
		玩家实例.属性.金币_掉落 = 配置["金币_掉落"]
		玩家实例.属性.再生 = 配置["再生"]
		玩家实例.属性.吸血率 = 配置["吸血率"]
		玩家实例.属性.收获 = 配置["收获"]
	
	# 保存到全局变量
	全局.角色 = 玩家实例

func _process(delta: float) -> void:
	if 全局.游戏暂停 : return
	波次序号.text = 敌人刷新器.获取波次序号()
	波次剩余时间.text = 敌人刷新器.获取波次剩余时间()


func 创建飘字文本(单位:Node2D) -> 飘字:
	var 实例 := 全局.飘字_场景.instantiate() as 飘字
	get_tree().root.add_child(实例)
	var 随机位置 := randf_range(0,TAU)*35
	var 生成位置 := 单位.global_position+Vector2.RIGHT.rotated(随机位置)
	实例.global_position = 生成位置
	return 实例

func _on_信号_阻挡_飘字(单位:Node2D) -> void:
	var 文本 = 创建飘字文本(单位)
	文本.飘字设置("阻挡成功!",飘字颜色_阻挡)


func _on_信号_伤害_飘字(单位:Node2D,碰撞盒:类_碰撞盒组件) -> void:
	var 文本 := 创建飘字文本(单位)
	var 颜色
	if 碰撞盒.触发暴击:
		颜色=飘字颜色_暴击
	else:
		颜色=飘字颜色_标准
	文本.飘字设置(str(碰撞盒.伤害),颜色)
