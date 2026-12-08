extends Control

## Radial speed lines while falling fast. Added under the HUD by GameManager.

@export var max_alpha: float = 0.35
@export var fall_threshold: float = 0.55

var _intensity := 0.0


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	var target := 0.0
	for node in get_tree().get_nodes_in_group("climbers"):
		if bool(node.get("is_local")):
			var fall_time := float(node.get("fall_time"))
			target = clampf((fall_time - fall_threshold) / 1.8, 0.0, 1.0)
			break
	_intensity = lerpf(_intensity, target, clampf(delta * 6.0, 0.0, 1.0))
	if target == 0.0 and _intensity < 0.01:
		_intensity = 0.0
	if _intensity > 0.0:
		queue_redraw()


func _draw() -> void:
	if _intensity <= 0.005:
		return
	var center := size * 0.5
	var radius := size.length() * 0.5
	var rng := RandomNumberGenerator.new()
	rng.seed = 1337
	for i in range(46):
		var angle := rng.randf_range(0.0, TAU)
		var inner := radius * rng.randf_range(0.45, 0.8)
		var outer := radius * rng.randf_range(0.9, 1.35)
		var width := rng.randf_range(1.0, 3.0)
		var alpha := max_alpha * _intensity * rng.randf_range(0.35, 1.0)
		var dir := Vector2(cos(angle), sin(angle))
		draw_line(center + dir * inner, center + dir * outer, Color(0.75, 0.88, 1.0, alpha), width)
