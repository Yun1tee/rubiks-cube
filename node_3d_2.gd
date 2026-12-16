extends Node3D

@export var cube_container: Node3D

@export var turn_duration: float = 0.2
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

func _get_cube_container() -> Node3D:
	return cube_container if cube_container != null else self
	
func turn_cube(axis: Vector3, angle: float) -> void:
	_is_turning = true

	var container := _get_cube_container()
	var start_basis: Basis = global_transform.basis.orthonormalized()
	var target_basis: Basis = (Basis(axis.normalized(), angle) * start_basis).orthonormalized()

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(container, "global_transform:basis", target_basis, turn_duration)
	tween.finished.connect(func() -> void:
		container.global_transform.basis = target_basis
		_is_turning = false
)

@export var right_x: float = 1.1
@export var layer_coords: Array[float] = [-1.1, 0.0, 1.1]
@export var position_tolerance: float = 0.15

func _unhandled_key_input(event: InputEvent) -> void:
	if _is_turning:
		return
	if event.is_action_pressed("make_r_perm"):
		_turn_right_face_x(-90)

func _turn_right_face_x(degrees: float) -> void:
	var container := _get_cube_container()
	var target_cubes: Array[Node3D] = []
	
	for node in get_tree().get_nodes_in_group(&"Rubiks_cube"):
		var cube := node as Node3D
		if cube != null and absf(cube.global_position.x - right_x) <= position_tolerance:
			target_cubes.append(cube)

	if target_cubes.is_empty():
		return
	
	_is_turning = true
	
	var world_parent := get_tree().current_scene
	var pivot := Node3D.new()
	world_parent.add_child(pivot)
	pivot.global_transform = Transform3D(Basis.IDENTITY, Vector3(right_x, 0.0, 0.0))
	
	for cube in target_cubes:
		var old_xform := cube.global_transform
		var p := cube.get_parent()
		if p != null:
			p.remove_child(cube)
		pivot.add_child(cube)
		cube.global_transform = old_xform
	
	var tween := create_tween()
	tween.tween_property(pivot, "rotation:x", pivot.rotation.x + deg_to_rad(degrees), turn_duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	await tween.finished
	
	for cube in target_cubes:
		var new_xform := cube.global_transform
		pivot.remove_child(cube)
		container.add_child(cube)
		cube.global_transform = new_xform
		cube.position = _snap_vec_to_grid(cube.position)
		
	pivot.queue_free()
	_is_turning = false
	
func _is_in_right_face(pos: Vector3) -> bool:
	if absf(pos.x - right_x) > position_tolerance:
		return false

	var y_ok := false
	var z_ok := false
	for coord in layer_coords:
		if absf(pos.y - coord) <= position_tolerance:
			y_ok = true
		if absf(pos.z - coord) <= position_tolerance:
			z_ok = true
	return y_ok and z_ok
	
func _snap_vec_to_grid(pos: Vector3) -> Vector3:
	for coord in layer_coords:
		if absf(pos.x - coord) < 0.05:
				pos.x = coord
		if absf(pos.y - coord) < 0.05:
				pos.y = coord
		if absf(pos.z - coord) < 0.05:
				pos.z = coord
	return pos
