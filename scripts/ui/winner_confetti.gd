extends Control

## Confetti burst when the race ends. Added under the HUD after the winner
## overlay, then triggered once by the HUD.

var _particles: CPUParticles2D


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_particles = CPUParticles2D.new()
	_particles.amount = 160
	_particles.lifetime = 2.6
	_particles.one_shot = true
	_particles.emitting = false
	_particles.explosiveness = 0.85
	_particles.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	_particles.emission_rect_extents = Vector2(380.0, 8.0)
	_particles.direction = Vector2(0.0, 1.0)
	_particles.spread = 55.0
	_particles.gravity = Vector2(0.0, 320.0)
	_particles.initial_velocity_min = 120.0
	_particles.initial_velocity_max = 420.0
	_particles.angular_velocity_min = -220.0
	_particles.angular_velocity_max = 220.0
	_particles.scale_amount_min = 0.6
	_particles.scale_amount_max = 1.6
	var gradient := Gradient.new()
	gradient.colors = PackedColorArray([
		Color(1.0, 0.8, 0.3),
		Color(0.4, 0.9, 1.0),
		Color(1.0, 0.4, 0.6),
	])
	_particles.color_initial_ramp = gradient
	var image := Image.create(8, 8, false, Image.FORMAT_RGBA8)
	image.fill(Color.WHITE)
	_particles.texture = ImageTexture.create_from_image(image)
	add_child(_particles)


func burst() -> void:
	if _particles == null:
		return
	_particles.position = Vector2(size.x * 0.5, 20.0)
	_particles.emission_rect_extents = Vector2(maxf(size.x * 0.3, 200.0), 8.0)
	_particles.restart()
	_particles.emitting = true
