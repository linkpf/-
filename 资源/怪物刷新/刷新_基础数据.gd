extends Resource
class_name 类_刷新_基础数据

enum  生成类型 {
	固定,
	随机
}

@export var 初始波次:int
@export var 结束波次:int
@export var 波次时间:=20.0
@export var 单位列表:Array[类_刷新_单位数据]

@export var 刷新类型:=生成类型.随机
@export var 固定_生成时间:=1.0
@export var 最小_生成时间:=1.0
@export var 最大_生成时间:=1.0

func 获取随机单位() -> PackedScene:
	if 单位列表.is_empty() :
		printerr("不存在单位!")
		return null
	
	var 敌人: Array[PackedScene]
	var 权重: Array[float]
	
	for 单位 in 单位列表:
		敌人.append(单位.单位场景)
		权重.append(单位.单位权重)
	
	var 随机数生成器 :=RandomNumberGenerator.new()
	var 随机敌人=敌人[随机数生成器.rand_weighted(权重)]
	return 随机敌人

func 有效波次序号(序号:int) ->bool:
	return 序号>=初始波次 and 序号<=结束波次
