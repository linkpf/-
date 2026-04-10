extends 类_物品基础
class_name 类_物品法宝	#物品特性,如升级,类型...

enum 法宝类型{
	近战,
	远程,
	辅助
}

@export var 类型:法宝类型
@export var 场景:PackedScene
@export var 属性:法宝属性
@export var 品质提升:类_物品法宝
