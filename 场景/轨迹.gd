extends Line2D
class_name 类_轨迹

@export var 角色 :类_角色
@export var 轨迹_长度 : =25
@export var 轨迹_时长 : =0.5

@onready var 计时_轨迹: Timer = %计时_轨迹

var 路径点 :Array[Vector2] = []
var 判断_冲刺中:= false

func _process(delta: float) -> void:
	if not 判断_冲刺中:
		return
	
	路径点.append(to_local(角色.global_position)+ Vector2(0,-28))
	if 路径点.size()>轨迹_长度:
		路径点.pop_front()
	
	points = 路径点

func 开始_轨迹() -> void:
	判断_冲刺中 = true
	clear_points()
	路径点.clear()
	计时_轨迹.start(轨迹_时长)


func _on_计时_轨迹_timeout() -> void:
	判断_冲刺中 = false
	clear_points()
	路径点.clear()
