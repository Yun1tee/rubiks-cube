extends Node3D

@export var turn_duration: float = 0.3
var _is_turning: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if _is_turning:
		return
		
	if event.is_action_pressed("rot_x_pos"):
		turn_cube(Vector3.RIGHT, PI / 2.0)
	elif event.is_action_pressed("rot_x_neg"):
		turn_cube(Vector3.RIGHT, -PI / 2.0)
	elif event.is_action_pressed("rot_y_pos"):
		turn_cube(Vector3.UP, PI / 2.0)
	elif event.is_action_pressed("rot_y_neg"):
		turn_cube(Vector3.UP, -PI / 2.0)

func turn_cube(axis: Vector3, angle: float) -> void:
	_is_turning = true

	var start_basis: Basis = global_transform.basis.orthonormalized()
	var target_basis: Basis = (Basis(axis.normalized(), angle) * start_basis).orthonormalized()

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_transform:basis", target_basis, turn_duration)
	tween.finished.connect(func() -> void:
		global_transform.basis = target_basis
		_is_turning = false
)

func _unhandled_key_input(event: InputEvent) -> void:
	if _is_turning:
		return
		if event.is_action_pressed("make_r_perm"):
			_turn_right_face_x(90)

func _turn_right_face_x(degrees: float) -> void:
	
