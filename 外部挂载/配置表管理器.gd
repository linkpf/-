extends Node
class_name 类_配置表管理器

var 主角配置 = []
var 法宝配置 = []
var 敌人配置 = []

func _ready():
	# 读取配置表
	读取主角配置()
	读取法宝配置()
	读取敌人配置()

func 读取主角配置():
	var 文件 = FileAccess.open("res://配置表/CSV配置/主角配置表.csv", FileAccess.READ)
	if 文件:
		var 内容 = 文件.get_as_text()
		文件.close()
		
		# 去除BOM
		内容 = 内容.replace("\ufeff", "")
		
		# 解析CSV
		var 行 = 内容.split("\n")
		var 表头 = 行[0].split(",")
		
		for i in range(1, 行.size()):
			if 行[i].strip_edges() == "":
				continue
			
			var 数据 = 行[i].split(",")
			var 配置 = {}
			for j in range(min(表头.size(), 数据.size())):
				配置[表头[j].strip_edges()] = 数据[j].strip_edges()
			
			# 转换数值类型
			if "类型" in 配置:
				配置["类型"] = int(配置["类型"])
			if "生命" in 配置:
				配置["生命"] = float(配置["生命"])
			if "生命恢复_波次" in 配置:
				配置["生命恢复_波次"] = float(配置["生命恢复_波次"])
			if "伤害" in 配置:
				配置["伤害"] = float(配置["伤害"])
			if "伤害增加_波次" in 配置:
				配置["伤害增加_波次"] = float(配置["伤害增加_波次"])
			if "速度" in 配置:
				配置["速度"] = int(配置["速度"])
			if "幸运" in 配置:
				配置["幸运"] = float(配置["幸运"])
			if "阻挡概率" in 配置:
				配置["阻挡概率"] = float(配置["阻挡概率"])
			if "金币_掉落" in 配置:
				配置["金币_掉落"] = int(配置["金币_掉落"])
			if "再生" in 配置:
				配置["再生"] = float(配置["再生"])
			if "吸血率" in 配置:
				配置["吸血率"] = float(配置["吸血率"])
			if "收获" in 配置:
				配置["收获"] = float(配置["收获"])
			
			主角配置.append(配置)

func 读取法宝配置():
	var 文件 = FileAccess.open("res://配置表/CSV配置/法宝配置表.csv", FileAccess.READ)
	if 文件:
		var 内容 = 文件.get_as_text()
		文件.close()
		
		# 去除BOM
		内容 = 内容.replace("\ufeff", "")
		
		# 解析CSV
		var 行 = 内容.split("\n")
		var 表头 = 行[0].split(",")
		
		for i in range(1, 行.size()):
			if 行[i].strip_edges() == "":
				continue
			
			var 数据 = 行[i].split(",")
			var 配置 = {}
			for j in range(min(表头.size(), 数据.size())):
				配置[表头[j].strip_edges()] = 数据[j].strip_edges()
			
			# 转换数值类型
			if "物品_类型" in 配置:
				配置["物品_类型"] = int(配置["物品_类型"])
			if "类型" in 配置:
				配置["类型"] = int(配置["类型"])
			if "基础伤害" in 配置:
				配置["基础伤害"] = float(配置["基础伤害"])
			if "精确度" in 配置:
				配置["精确度"] = float(配置["精确度"])
			if "冷却" in 配置:
				配置["冷却"] = float(配置["冷却"])
			if "命中率" in 配置:
				配置["命中率"] = float(配置["命中率"])
			if "暴击率" in 配置:
				配置["暴击率"] = float(配置["暴击率"])
			if "暴击伤害" in 配置:
				配置["暴击伤害"] = float(配置["暴击伤害"])
			if "射程" in 配置:
				配置["射程"] = int(配置["射程"])
			if "击退" in 配置:
				配置["击退"] = float(配置["击退"])
			if "吸血" in 配置:
				配置["吸血"] = float(配置["吸血"])
			if "后坐力" in 配置:
				配置["后坐力"] = int(配置["后坐力"])
			if "后坐力_持续时间" in 配置:
				配置["后坐力_持续时间"] = float(配置["后坐力_持续时间"])
			if "攻击_持续时间" in 配置:
				配置["攻击_持续时间"] = float(配置["攻击_持续时间"])
			if "返回_持续时间" in 配置:
				配置["返回_持续时间"] = float(配置["返回_持续时间"])
			if "远程_射速" in 配置:
				配置["远程_射速"] = float(配置["远程_射速"])
			if "远程_穿透" in 配置:
				配置["远程_穿透"] = int(配置["远程_穿透"])
			if "物品_消耗" in 配置:
				配置["物品_消耗"] = int(配置["物品_消耗"])
			
			法宝配置.append(配置)

func 读取敌人配置():
	var 文件 = FileAccess.open("res://配置表/CSV配置/敌人配置表.csv", FileAccess.READ)
	if 文件:
		var 内容 = 文件.get_as_text()
		文件.close()
		
		# 去除BOM
		内容 = 内容.replace("\ufeff", "")
		
		# 解析CSV
		var 行 = 内容.split("\n")
		var 表头 = 行[0].split(",")
		
		for i in range(1, 行.size()):
			if 行[i].strip_edges() == "":
				continue
			
			var 数据 = 行[i].split(",")
			var 配置 = {}
			for j in range(min(表头.size(), 数据.size())):
				配置[表头[j].strip_edges()] = 数据[j].strip_edges()
			
			# 转换数值类型
			if "类型" in 配置:
				配置["类型"] = int(配置["类型"])
			if "生命" in 配置:
				配置["生命"] = float(配置["生命"])
			if "生命恢复_波次" in 配置:
				配置["生命恢复_波次"] = float(配置["生命恢复_波次"])
			if "伤害" in 配置:
				配置["伤害"] = float(配置["伤害"])
			if "伤害增加_波次" in 配置:
				配置["伤害增加_波次"] = float(配置["伤害增加_波次"])
			if "速度" in 配置:
				配置["速度"] = int(配置["速度"])
			if "幸运" in 配置:
				配置["幸运"] = float(配置["幸运"])
			if "阻挡概率" in 配置:
				配置["阻挡概率"] = float(配置["阻挡概率"])
			if "金币_掉落" in 配置:
				配置["金币_掉落"] = int(配置["金币_掉落"])
			if "再生" in 配置:
				配置["再生"] = float(配置["再生"])
			if "吸血率" in 配置:
				配置["吸血率"] = float(配置["吸血率"])
			if "收获" in 配置:
				配置["收获"] = float(配置["收获"])
			
			敌人配置.append(配置)

func 获取主角配置(名称):
	for 配置 in 主角配置:
		if 配置["名称"] == 名称:
			return 配置
	return null

func 获取法宝配置(名称):
	for 配置 in 法宝配置:
		if 配置["物品_名称"] == 名称:
			return 配置
	return null

func 获取敌人配置(名称):
	for 配置 in 敌人配置:
		if 配置["名称"] == 名称:
			return 配置
	return null
