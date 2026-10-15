extends MeshInstance3D
@export var movement_speed = 2
@export var normal_speed = 2
@export var sprint_speed = 4
# Called when the node enters the scene tree for the first time.
func _ready() -> void:



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("Sprint"):
		movement_speed = sprint_speed
	else:
		movement_speed = normal_speed
	if Input.is_action_pressed("Move_Right"):
		position = position + (Vector3.RIGHT * movement_speed) * delta
	if Input.is_action_pressed("Move_Left"):
		position = position + (Vector3.LEFT * movement_speed) * delta
	if Input.is_action_pressed("Move_Up"):
		position = position + (Vector3.UP * movement_speed) * delta
	if Input.is_action_pressed("Move_Down"):
		position = position + (Vector3.DOWN * movement_speed) * delta
	if Input.is_action_pressed("Move_Forward"):
		position = position + (Vector3.FORWARD * movement_speed) * delta
	if Input.is_action_pressed("Move_Back"):
		position = position + (Vector3.BACK * movement_speed) * delta
