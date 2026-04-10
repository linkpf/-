extends Node2D
class_name 类_单位

@export var 属性:类_单位属性
@onready var 角色精灵: Sprite2D = %角色精灵
@onready var 视觉效果: Node2D = %视觉效果
@onready var 动画: AnimationPlayer = $动画
@onready var 健康组件: 类_健康组件 = $健康组件
@onready var 计时器_闪光: Timer = $计时器_闪光

func _ready() -> void:
	健康组件.初始化生命(属性)

func 设置_闪光材质() -> void:
	角色精灵.material = 全局.闪光
	计时器_闪光.start()

func _on_伤害盒组件_信号_受到伤害(碰撞盒: 类_碰撞盒组件) -> void:
	if 健康组件.当前生命 <= 0:
		return
	var 阻挡判定:=全局.阻挡判定(属性.阻挡概率/100)
	if 阻挡判定:
		全局._on_信号_阻挡_飘字.emit(self)
		return
	
	
	设置_闪光材质()
	健康组件.受到伤害(碰撞盒.伤害)
	全局._on_信号_伤害_飘字.emit(self,碰撞盒)
	
	print("%s: %d" % [name,健康组件.当前生命])


func _on_计时器_闪光_timeout() -> void:
	角色精灵.material = null
