extends Panel
class_name 状态容器
@onready var 生命_数值: Label = %生命_数值
@onready var 再生_数值: Label = %再生_数值
@onready var 吸血_数值: Label = %吸血_数值
@onready var 伤害_数值: Label = %伤害_数值
@onready var 幸运_数值: Label = %幸运_数值
@onready var 速度_数值: Label = %速度_数值
@onready var 阻挡_数值: Label = %阻挡_数值
@onready var 收获_数值: Label = %收获_数值

func _process(delta: float) -> void:
	if not is_instance_valid(全局.角色):
		return
	生命_数值.text = str(全局.角色.属性.生命)
	再生_数值.text = str(全局.角色.属性.再生)
	吸血_数值.text = str(全局.角色.属性.吸血率)+"%"
	伤害_数值.text = str(全局.角色.属性.伤害)
	幸运_数值.text = str(全局.角色.属性.幸运)
	速度_数值.text = str(全局.角色.属性.速度)
	阻挡_数值.text = str(全局.角色.属性.阻挡概率)+"%"
	收获_数值.text = str(全局.角色.属性.收获)
