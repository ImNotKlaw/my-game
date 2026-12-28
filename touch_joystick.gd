class_name TouchJoystick
extends Node2D
## Floating joystick: appears where the finger lands, drag to steer.

const RADIUS := 100.0
const KNOB_RADIUS := 40.0

## Direction and strength of the drag, with length 0 to 1.
var direction := Vector2.ZERO

var _touch_index := -1


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and _touch_index == -1:
			_touch_index = event.index
			position = event.position
			queue_redraw()
		elif not event.pressed and event.index == _touch_index:
			_release()
	elif event is InputEventScreenDrag and event.index == _touch_index:
		direction = ((event.position - position) / RADIUS).limit_length()
		queue_redraw()


func _notification(what: int) -> void:
	# The release event can be lost when the app goes to the background.
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		_release()


func _release() -> void:
	_touch_index = -1
	direction = Vector2.ZERO
	queue_redraw()


func _draw() -> void:
	if _touch_index == -1:
		return
	draw_circle(Vector2.ZERO, RADIUS, Color(1, 1, 1, 0.15))
	draw_circle(direction * RADIUS, KNOB_RADIUS, Color(1, 1, 1, 0.4))
