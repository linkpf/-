extends Control

@onready var 兔兔按钮 = $角色选择容器/角色按钮容器/兔兔按钮
@onready var 圆球1号按钮 = $角色选择容器/角色按钮容器/圆球1号按钮
@onready var 格斗家按钮 = $角色选择容器/角色按钮容器/格斗家按钮
@onready var 狂战士按钮 = $角色选择容器/角色按钮容器/狂战士按钮
@onready var 瓜皮按钮 = $角色选择容器/角色按钮容器/瓜皮按钮
@onready var 开始游戏按钮 = $开始游戏按钮
@onready var 退出游戏按钮 = $退出游戏按钮

var 当前选择角色 = null
var 角色数据 = {
	"兔兔": preload("res://资源/单位/玩家/兔兔.tres"),
	"圆球1号": preload("res://资源/单位/玩家/圆球1号.tres"),
	"格斗家": preload("res://资源/单位/玩家/格斗家.tres"),
	"狂战士": preload("res://资源/单位/玩家/狂战士.tres"),
	"瓜皮": preload("res://资源/单位/玩家/瓜皮.tres")
}

func _ready():
	# 连接按钮信号
	兔兔按钮.pressed.connect(func(): 选择角色("兔兔"))
	圆球1号按钮.pressed.connect(func(): 选择角色("圆球1号"))
	格斗家按钮.pressed.connect(func(): 选择角色("格斗家"))
	狂战士按钮.pressed.connect(func(): 选择角色("狂战士"))
	瓜皮按钮.pressed.connect(func(): 选择角色("瓜皮"))
	开始游戏按钮.pressed.connect(开始游戏)
	退出游戏按钮.pressed.connect(退出游戏)
	
	# 初始化按钮状态
	更新按钮状态()

func 选择角色(角色名称):
	当前选择角色 = 角色名称
	更新按钮状态()

func 更新按钮状态():
	# 重置所有按钮样式
	var 按钮列表 = [兔兔按钮, 圆球1号按钮, 格斗家按钮, 狂战士按钮, 瓜皮按钮]
	for 按钮 in 按钮列表:
		按钮.add_theme_color_override("font_color", Color(1, 1, 1))
		按钮.add_theme_color_override("font_color_hover", Color(1, 1, 1))
		按钮.add_theme_color_override("font_color_pressed", Color(1, 1, 1))
	
	# 高亮当前选择的角色按钮
	if 当前选择角色:
		var 选中按钮 = {
			"兔兔": 兔兔按钮,
			"圆球1号": 圆球1号按钮,
			"格斗家": 格斗家按钮,
			"狂战士": 狂战士按钮,
			"瓜皮": 瓜皮按钮
		}[当前选择角色]
		选中按钮.add_theme_color_override("font_color", Color(1, 1, 0))
		选中按钮.add_theme_color_override("font_color_hover", Color(1, 1, 0))
		选中按钮.add_theme_color_override("font_color_pressed", Color(1, 1, 0))

func 开始游戏():
	if not 当前选择角色:
		print("请选择一个角色")
		return
	
	# 保存选择的角色数据
	全局.选中角色 = 当前选择角色
	全局.角色数据 = 角色数据[当前选择角色]
	
	# 加载战斗场景
	get_tree().change_scene_to_file("res://场景/战斗场景.tscn")

func 退出游戏():
	get_tree().quit()
