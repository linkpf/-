extends Resource
class_name 类_单位属性

enum 单位类型 {
	玩家,
	敌人,
}
@export var 名称 :String
@export var 类型 :单位类型
@export var 图标 :Texture2D
@export var 生命 : =1.0
@export var 生命恢复_波次 : =1.0
@export var 伤害 : =1.0
@export var 伤害增加_波次 : =1.0
@export var 速度 :=300
@export var 幸运 := 1.0
@export var 阻挡概率 :=0.0
@export var 金币_掉落 := 1
@export var 再生 := 0.0
@export var 吸血率 := 0.0
@export var 收获 := 0.0
