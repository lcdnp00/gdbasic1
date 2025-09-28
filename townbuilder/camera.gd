extends Camera3D

var mouse_speed : float = 0.01
var zooming : float = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _input(event: InputEvent) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseMotion and Input.is_action_pressed("click"):
		position.x += event.relative.x
		position.z += event.relative.y
	if Input.is_action_just_pressed("zoom_in"):
		position += Vector3(0, 0, zooming) * basis
	if Input.is_action_just_pressed("zoom_out"):
		position += Vector3(0, 0, -zooming) * basis

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
