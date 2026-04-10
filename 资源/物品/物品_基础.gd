extends Resource
class_name 类_物品基础	#基础的物品特性,如名称,图标,描述,品质,价值(消耗)

enum 物品类型{
	法宝,
	升级技能,
	被动技能
}

@export var 物品_名称:String
@export var 物品_图标:Texture2D
@export var 物品_品质:全局.品质
@export var 物品_类型:物品类型
@export var 物品_消耗:int

func 物品_获取描述() -> String:
	return ""
