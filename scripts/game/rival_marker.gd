extends Node3D

## Floating nameplate above a rival climber. Spawned by GameManager for every
## remote player.

var target: Node3D = null

var _label: Label3D = null


func _ready() -> void:
	_label = Label3D.new()
	_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_label.no_depth_test = true
	_label.font_size = 64
	_label.pixel_size = 0.01
	_label.outline_size = 14
	_label.modulate = Color(1.0, 0.9, 0.55, 0.9)
	add_child(_label)


func _process(_delta: float) -> void:
	if not is_instance_valid(target):
		queue_free()
		return
	global_position = target.global_position + Vector3(0.0, 1.4, 0.0)
	var camera := get_viewport().get_camera_3d()
	if camera != null and _label != null:
		var distance := camera.global_position.distance_to(global_position)
		_label.text = "%s - %.0f m" % [str(target.get("display_name")), distance]
