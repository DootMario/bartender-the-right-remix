class_name Arm
extends Node2D
## Stretchy bartender arm.
## Reaches to a world position, copies a texture into the hand, carries it
## to `pour_pos`, then returns. Emits `grabbed` once the texture is taken
## and `returned` once the hand is back at rest. Never touches nodes
## outside its own scene.

signal grabbed
signal returned

@export_group("Geometry")
## Offset from the arm's origin to the shoulder, in arm-local space.
@export var shoulder_offset: Vector2 = Vector2.ZERO
## Where the hand pours, in world space.
@export var pour_pos: Vector2 = Vector2(640, 300)
## How far the Line2D bows outward. 0 = straight arm.
@export var bend_amount: float = 8.0

@export_group("Timing")
@export var reach_time: float = 0.20
@export var tilt_time: float = 0.25
@export var return_tilt_time: float = 0.15
@export var retract_time: float = 0.22
@export var tilt_angle_deg: float = -35.0

@onready var _line: Line2D = $Line
@onready var _hand: Node2D = $Hand
@onready var _held_sprite: TextureRect = $Hand/HeldBottle

var _home_local: Vector2
var _tween: Tween
var _holding: bool = false


func _ready() -> void:
	_line.position = Vector2.ZERO
	_held_sprite.visible = false
	_hand.position = shoulder_offset
	_update_line()


func _process(_delta: float) -> void:
	_update_line()


## Reach to `home_pos_global` (world space, the grab point on the shelf),
## lift `texture`, then carry it to `pour_pos`.
func grab(texture: Texture2D, home_pos_global: Vector2) -> void:
	_kill_tween()
	_home_local = to_local(home_pos_global)

	_held_sprite.visible = false
	_holding = false

	_tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_tween.tween_property(_hand, "position", _home_local, reach_time)
	_tween.parallel().tween_property(_hand, "rotation", 0.0, reach_time)
	_tween.tween_callback(_on_reached.bind(texture))
	_tween.tween_property(_hand, "position", to_local(pour_pos), tilt_time)
	_tween.parallel().tween_property(_hand, "rotation", deg_to_rad(tilt_angle_deg), tilt_time)


## Return to the shelf if holding, or abort to the shoulder if mid-reach.
func release() -> void:
	_kill_tween()
	_tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	if _holding:
		_tween.tween_property(_hand, "rotation", 0.0, return_tilt_time)
		_tween.tween_property(_hand, "position", _home_local, retract_time)
	else:
		_tween.tween_property(_hand, "position", shoulder_offset, retract_time)
		_tween.parallel().tween_property(_hand, "rotation", 0.0, retract_time)
	_tween.tween_callback(_on_returned)


func _on_reached(texture: Texture2D) -> void:
	_set_held_texture(texture)
	_held_sprite.visible = true
	_holding = true
	grabbed.emit()


func _on_returned() -> void:
	_held_sprite.visible = false
	_holding = false
	returned.emit()


func _set_held_texture(texture: Texture2D) -> void:
	_held_sprite.texture = texture
	var size := texture.get_size()
	_held_sprite.size = size
	# Anchor the sprite's top-center (the bottle's neck) at the hand's origin,
	# so rotating `_hand` tilts the bottle from the neck.
	_held_sprite.position = Vector2(-size.x * 0.5, 0.0)


func _update_line() -> void:
	var shoulder := shoulder_offset
	var hand := _hand.position
	var delta := hand - shoulder
	var length := delta.length()

	if length < 1.0:
		_line.visible = false
		return
	_line.visible = true

	var perp := delta.normalized().orthogonal()
	const SEGMENTS := 6
	var points := PackedVector2Array()
	for i in SEGMENTS + 1:
		var t := float(i) / float(SEGMENTS)
		var base := shoulder.lerp(hand, t)
		var bend := sin(t * PI) * bend_amount
		points.append(base + perp * bend)
	_line.points = points


func _kill_tween() -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	_tween = null
