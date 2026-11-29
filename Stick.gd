extends Sprite

var radiusJoyStick
var radiusJoyBase
var direction = Vector2.ZERO
var maxLength
# Called when the node enters the scene tree for the first time.
func _ready():
	$"../../TouchJoystick".hide()
	add_to_group("joystick")
	radiusJoyStick = global_scale.x * texture.get_size().x/2
	radiusJoyBase = $"../Base".global_scale.x * $"../Base".texture.get_size().x/2
	maxLength = radiusJoyBase - radiusJoyStick

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func _input(event):
	if event is InputEventScreenDrag:
		position.x = position.x + event.relative.x
		position.y = position.y + event.relative.y
		if position.length() > maxLength:
			var angle = position.angle()
			position.x = cos(angle) * maxLength
			position.y = sin(angle) * maxLength
		direction = position / maxLength
		
	elif event is InputEventScreenTouch and !event.pressed:
		position.x = 0
		position.y = 0
		direction = Vector2.ZERO

func show_joystick():
	if OS.has_touchscreen_ui_hint():
		show()
		$"../../TouchJoystick".show()

func hide_joystick():
	position = Vector2.ZERO
	direction = Vector2.ZERO
	$"../../TouchJoystick".hide()
