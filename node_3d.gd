extends Node

@export var turn_duration: float = 0.3
@export var right_x: float = 1.1
@export var layer_coords: Array[float] = [-1.1, 0.0, 1.1]
@export var position_tolerance: float = 0.15

func _unhandled_key_input(event: InputEvent) -> void:
	if _is_turning:
		return
	if event.is_action_pressed("make_r_perm"):
		_turn_right_face_x(-90)

func _turn_right_face_x(degrees: float) -> void:
	var target_cubes: Array[Node3D] = []
	
	for node in get_tree().get_nodes_in_group(&"Rubiks_cube"):
		var cube := node as Node3D
		if cube != null and _is_in_right_face(cube.global_position):
			target_cubes.append(cube)

	if target_cubes.is_empty():
		return
	_is_turning = true
	var pivot := Node3D.new()
	add_child(pivot)
	pivot.global_position = Vector3(right_x, 0.0, 0.0)
	
	for cube in target_cubes:
		var old_xform := cube.global_transform
		cube.get_parent().remove_child(cube)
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
		get_tree().current_scene.add_child(cube)
		cube.global_transform = _snap_position_to_grid(new_xform)
		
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
	
func _snap_position_to_grid(xform: Transform3D) -> Transform3D:
	for coord in layer_coords:
		if absf(xform.origin.x - coord) < 0.05:
				xform.origin.x = coord
		if absf(xform.origin.y - coord) < 0.05:
				xform.origin.y = coord
		if absf(xform.origin.z - coord) < 0.05:
				xform.origin.z = coord
	return xform
