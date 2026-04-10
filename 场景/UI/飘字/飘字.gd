extends Node2D
class_name 飘字
@onready var 飘字内容: Label = $飘字内容

func 飘字设置(文字:String,颜色:Color) -> void:
	飘字内容.text = 文字
	modulate = 颜色
	scale = Vector2.ZERO
	
	rotation = deg_to_rad(randf_range(-10,10))
	var 随机缩放比例 = randf_range(0.8,1.6)
	
	var 补间动画 = create_tween()
	补间动画.parallel().tween_property(self,"scale",随机缩放比例*Vector2.ONE,0.5)
	补间动画.parallel().tween_property(self,"global_position",global_position+Vector2.UP*15,0.5)
	
	补间动画.tween_interval(0.5)
	补间动画.parallel().tween_property(self,"scale",Vector2.ZERO,0.5)
	补间动画.parallel().tween_property(self,"modulate:a",0.0,0.5)
	
	await 补间动画.finished
	queue_free()
