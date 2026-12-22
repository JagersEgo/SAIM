extends CharacterBody3D
class_name PlayerCharacter

# Field of view is configured as a horizontal FOV (the convention used by
# Overwatch and most other shooters), so the camera is switched to KEEP_WIDTH.
# Godot's Camera3D defaults to KEEP_HEIGHT, which makes the same number far
# wider than the equivalent value in an external game.
const FOV_MIN := 10.0
const FOV_MAX := 170.0
const FOV_DEFAULT := 103.0

@onready var head = $head
@onready var ui: CanvasLayer = $ui
@onready var stat_track: Node = $StatTrack

func _ready() -> void:
	apply_fov()

func apply_fov() -> void:
	var camera := $head/Camera3D as Camera3D
	camera.keep_aspect = Camera3D.KEEP_WIDTH

	var wanted: float = Config.fov
	if not is_finite(wanted):
		ConfigManager.push_notification(
			ConfigManager.NotificationTypes.WARN,
			self.name,
			"fov must be finite, using default %s: %s" % [FOV_DEFAULT, wanted]
		)
		wanted = FOV_DEFAULT
	elif wanted < FOV_MIN or wanted > FOV_MAX:
		ConfigManager.push_notification(
			ConfigManager.NotificationTypes.WARN,
			self.name,
			"fov out of range (%s-%s), clamped: %s" % [FOV_MIN, FOV_MAX, wanted]
		)
		wanted = clampf(wanted, FOV_MIN, FOV_MAX)

	camera.fov = wanted

func add_gun(gun: Node3D):
	gun.reparent(head)
	
	gun.connect(gun.shoot, stat_track.add_shot())
	gun.connect(gun.got_a_hurt, stat_track.add_hit())
	gun.connect(gun.got_kill, stat_track.add_kill())
