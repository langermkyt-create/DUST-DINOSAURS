extends SceneTree

func _initialize() -> void:
	var world := Node3D.new()
	world.set_script(load("res://scripts/world.gd"))
	var body_mesh := world.call("_make_triceratops_body_mesh") as ArrayMesh
	if body_mesh == null or body_mesh.get_surface_count() != 1:
		_fail(world, "Triceratops body generator must return one continuous mesh.")
		return
	var arrays := body_mesh.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var bounds := body_mesh.get_aabb()
	if vertices.size() != 1037 or indices.size() != 6132 or indices.size() % 3 != 0 or normals.size() != vertices.size():
		_fail(world, "Triceratops body loft must weld its 37×28 rings and retain the open-tail-sleeve triangle budget.")
		return
	if vertices.size() >= indices.size():
		_fail(world, "Triceratops body loft must share ring vertices instead of keeping a flat-shaded expanded triangle stream.")
		return
	for index in indices:
		if index < 0 or index >= vertices.size():
			_fail(world, "Triceratops body index buffer references a missing vertex.")
			return
	if bounds.size.x < 1.8 or bounds.size.y < 1.45 or bounds.size.z < 3.8:
		_fail(world, "Triceratops body loft must preserve a broad barrel, deep chest and tapered pelvis.")
		return
	var rear_ring_count := 0
	var rear_center_count := 0
	for vertex in vertices:
		if absf(vertex.z - bounds.end.z) <= 0.0001:
			rear_ring_count += 1
			if absf(vertex.x) <= 0.0001 and absf(vertex.y - 1.32) <= 0.0001:
				rear_center_count += 1
	if rear_ring_count != 28 or rear_center_count != 0:
		_fail(world, "Triceratops pelvis sleeve must end in one uncapped 28-vertex ring for the buried tail to occlude.")
		return
	for normal in normals:
		if not normal.is_finite() or absf(normal.length() - 1.0) > 0.03:
			_fail(world, "Welded triceratops body normals must be finite and normalized.")
			return
	print("Triceratops body regression passed: ", indices.size() / 3,
		" indexed triangles, ", vertices.size(), " shared vertices, normalized smooth-loft normals, and continuous shoulder-to-tail-root sleeve bounds.")
	world.free()
	quit(0)

func _fail(world: Node3D, message: String) -> void:
	if is_instance_valid(world):
		world.free()
	push_error(message)
	quit(1)
