extends Node3D
@export var spacing := 1.1

func _ready() -> void:
	var mesh := BoxMesh.new()
	mesh.size = Vector3.ONE
	for x in [-1, 0, 1]:
		for y in [-1, 0, 1]:
			for z in [-1, 0, 1]:
				var box := MeshInstance3D.new()
				box.mesh = mesh
				box.position = Vector3(x, y, z) * spacing
				add_child(box)
