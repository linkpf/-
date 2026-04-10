extends Node2D
class_name 类_充能行为

@export var 敌人:类_敌人
@export var 充能特效:AnimationPlayer
@export var 准备时间:=1.0
@export var 冷却时间:=3.0

var 当前冷却:=0.0
var 冲刺目标位置:=Vector2.ZERO
var 冲刺中:=false

func _process(delta: float) -> void:
	if 敌人 == null:
		return
	if 冲刺中:
		敌人.global_position = 敌人.global_position.move_toward(冲刺目标位置,敌人.属性.速度*5*delta)
		if 敌人.global_position.distance_to(冲刺目标位置)<50:
			结束冲刺()
	else:
		if 当前冷却 > 0:
			当前冷却 -= delta
		else :
			if is_instance_valid(全局.角色):
				冲刺目标位置 = 全局.角色.global_position
				开始冲刺()

func _ready() -> void:
	当前冷却 = 冷却时间


func 结束冲刺() ->void:
	冲刺中 = false
	当前冷却 = 冷却时间
	敌人.可以移动 = true

func 开始冲刺() -> void:
	敌人.可以移动 = false
	充能特效.play("充能")
	await 充能特效.animation_finished
	冲刺中 = true
