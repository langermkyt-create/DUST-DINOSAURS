extends SceneTree

func _initialize() -> void:
	var world := Node3D.new()
	world.set_script(load("res://scripts/world.gd"))
	var mesh: ArrayMesh = world.call("_make_tyrannosaur_body_mesh")
	if mesh == null or mesh.get_surface_count() != 1:
		_fail(world, "Tyrannosaur body loft must produce one continuous surface.")
		return
	var arrays := mesh.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var bounds := mesh.get_aabb()
	if vertices.size() != 794 or indices.size() != 4752 or indices.size() % 3 != 0 or normals.size() != vertices.size():
		_fail(world, "Tyrannosaur body loft must weld 33×24 ring vertices while preserving 1,584 triangles.")
		return
	for index in indices:
		if index < 0 or index >= vertices.size():
			_fail(world, "Tyrannosaur body index buffer references a missing vertex.")
			return
	for triangle in range(0, indices.size(), 3):
		var a: Vector3 = vertices[indices[triangle]]
		var b: Vector3 = vertices[indices[triangle + 1]]
		var c: Vector3 = vertices[indices[triangle + 2]]
		if (b - a).cross(c - a).length_squared() <= 0.00000001:
			_fail(world, "Tyrannosaur body loft contains a degenerate indexed triangle.")
			return
	for normal in normals:
		if not normal.is_finite() or absf(normal.length() - 1.0) > 0.03:
			_fail(world, "Tyrannosaur body loft normals must be finite and normalized.")
			return
	if bounds.size.x < 1.5 or bounds.size.y < 1.5 or bounds.size.z < 4.0:
		_fail(world, "Tyrannosaur body loft must retain muzzle-to-pelvis anatomical proportions.")
		return

	world.call("_build_tyrannosaur", Vector3.ZERO, 1.0)
	var body := world.find_child("TyrannosaurBody", true, false) as MeshInstance3D
	if body == null or body.mesh == null:
		_fail(world, "The live tyrannosaur must install the continuous body loft.")
		return
	print("Tyrannosaur anatomy regression passed: ", indices.size() / 3,
		" indexed body triangles from ", vertices.size(), " shared vertices, normalized normals, and live scene integration.")
	world.free()
	quit(0)

func _fail(world: Node3D, message: String) -> void:
	if is_instance_valid(world):
		world.free()
	push_error(message)
	quit(1)
