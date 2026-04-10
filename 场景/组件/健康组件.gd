extends Node
class_name 类_健康组件

signal 信号_单位_受击
signal 信号_单位_死亡
signal 信号_生命_变化(最大生命:float,当前生命:float)

var 最大生命:=1.0
var 当前生命:=1.0

func 初始化生命(属性:类_单位属性) -> void:
	最大生命 = owner.属性.生命
	当前生命 = 最大生命
	信号_生命_变化.emit(最大生命,当前生命)

func 受到伤害(伤害值:float) ->void:
	if 当前生命 <= 0:
		return
	当前生命 -= 伤害值
	当前生命 = max(0,当前生命)
	
	信号_单位_受击.emit()
	信号_生命_变化.emit(最大生命,当前生命)
	
	if 当前生命 <= 0:
		当前生命 = 0
		信号_单位_死亡.emit()
		死亡()

func 治疗(治疗值:float) -> void:
	if 当前生命 <= 0:
		return
	当前生命+=治疗值
	当前生命 = min(当前生命,最大生命)
	
	信号_生命_变化.emit(最大生命,当前生命)

func 死亡() -> void:
	owner.queue_free()
