extends Control

## Vertical race rail with one dot per racer. Added under the HUD.

const MAX_ALTITUDE := 142.0

var _entries: Array = []
var _local_id := 0


func _ready() -> void:
	set_anchors_preset(Control.PRESET_LEFT_WIDE)
	offset_left = 22.0
	offset_right = 150.0
	offset_top = 220.0
	offset_bottom = -220.0
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func update_state(state: Dictionary) -> void:
	_entries = state.get("players", [])
	_local_id = int(state.get("local_peer_id", 0))
	queue_redraw()


func _draw() -> void:
	var rail_x := size.x - 22.0
	var top := 10.0
	var bottom := size.y - 10.0
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(rail_x, bottom),
			Vector2(rail_x - 30.0, bottom),
			Vector2(rail_x, top),
		]),
		Color(0.15, 0.25, 0.38, 0.35)
	)
	draw_line(Vector2(rail_x, top), Vector2(rail_x, bottom), Color(0.4, 0.6, 0.8, 0.35), 6.0)
	draw_circle(Vector2(rail_x, top), 7.0, Color(0.4, 0.9, 1.0, 0.8))
	var sorted: Array = _entries.duplicate(true)
	sorted.sort_custom(func(a: Variant, b: Variant) -> bool:
		return float((a as Dictionary).get("highest_y", 0.0)) < float((b as Dictionary).get("highest_y", 0.0)))
	for entry in sorted:
		if not (entry is Dictionary):
			continue
		var item: Dictionary = entry
		var ratio := clampf(float(item.get("highest_y", 0.0)) / MAX_ALTITUDE, 0.0, 1.0)
		var y := lerpf(bottom, top, ratio)
		var color: Color = item.get("color", Color.WHITE)
		var is_local := int(item.get("peer_id", 0)) == _local_id
		var radius := 9.0 if is_local else 7.0
		draw_circle(Vector2(rail_x, y), radius, color)
		if is_local:
			draw_arc(Vector2(rail_x, y), radius + 3.0, 0.0, TAU, 24, Color.WHITE, 2.0)
		draw_string(
			ThemeDB.fallback_font,
			Vector2(rail_x + 14.0, y + 4.0),
			str(item.get("name", "")).substr(0, 8),
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			12,
			color
		)
