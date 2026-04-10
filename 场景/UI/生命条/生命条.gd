extends Control
class_name 类_生命条

@export var 背景颜色:Color
@export var 填充颜色:Color

@onready var 生命值: Label = $生命值
@onready var 百分比条: ProgressBar = $百分比条

func _ready() -> void:
	var 背景风格 := 百分比条.get_theme_stylebox("background").duplicate()
	背景风格.bg_color = 背景颜色
	var 填充风格 := 百分比条.get_theme_stylebox("fill").duplicate()
	填充风格.bg_color = 填充颜色
	
	百分比条.add_theme_stylebox_override("background",背景风格)
	百分比条.add_theme_stylebox_override("fill",填充风格)
	
func 更新_生命条(进度值:float,实际值:float) ->void:
	百分比条.value = 进度值
	生命值.text = str(实际值)


func _on_健康组件_信号_生命_变化(最大生命: float, 当前生命: float) -> void:
	var 进度值 = 当前生命/最大生命
	更新_生命条(进度值,当前生命)
