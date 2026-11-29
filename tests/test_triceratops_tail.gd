extends SceneTree

func _initialize() -> void:
	var world := Node3D.new()
	world.set_script(load("res://scripts/world.gd"))
	world.call("_make_triceratops", Vector3.ZERO, 1.0, 0.0)
	world.call("_make_triceratops", Vector3(18.0, 0.0, -18.0), 0.78, 0.45)

	if world.get_child_count() != 2:
		_fail(world, "Tail boundary regression must construct two differently scaled herd animals.")
		return
	var constants: Dictionary = world.get_script().get_script_constant_map()
	var sway_amplitude := float(constants.get("TRICERATOPS_TAIL_SWAY_AMPLITUDE", 1.0))
	if sway_amplitude > 0.005 or 0.46 * sin(sway_amplitude) > 0.0025:
		_fail(world, "Tail-root sway must keep the shared boundary displacement below 2.5 mm.")
		return

	var first_animal := world.get_child(0) as Node3D
	var second_animal := world.get_child(1) as Node3D
	var first_body := first_animal.get_node_or_null("TriceratopsBody") as MeshInstance3D
	var second_body := second_animal.get_node_or_null("TriceratopsBody") as MeshInstance3D
	var first_pivot := first_animal.get_node_or_null("TriceratopsTailPivot") as Node3D
	var second_pivot := second_animal.get_node_or_null("TriceratopsTailPivot") as Node3D
	var first_tail := first_animal.find_child("TriceratopsTail", true, false) as MeshInstance3D
	var second_tail := second_animal.find_child("TriceratopsTail", true, false) as MeshInstance3D
	if first_body == null or second_body == null or first_pivot == null or second_pivot == null or first_tail == null or second_tail == null:
		_fail(world, "Each triceratops must expose a body, named tail pivot and tail mesh for boundary validation.")
		return
	if first_body.mesh == null or first_body.mesh != second_body.mesh:
		_fail(world, "Herd triceratops must reuse one immutable body mesh.")
		return
	if first_tail.mesh == null or first_tail.mesh != second_tail.mesh:
		_fail(world, "Herd triceratops must reuse one immutable tail mesh.")
		return
	if first_tail.material_override != first_body.material_override or second_tail.material_override != second_body.material_override:
		_fail(world, "Each animal's body and tail must share one skin material across the open boundary.")
		return
	if first_tail.material_override == second_tail.material_override:
		_fail(world, "Each animal must retain its own skin material while sharing only immutable geometry.")
		return

	var tail_arrays := first_tail.mesh.surface_get_arrays(0)
	var tail_vertices: PackedVector3Array = tail_arrays[Mesh.ARRAY_VERTEX]
	var tail_indices: PackedInt32Array = tail_arrays[Mesh.ARRAY_INDEX]
	if tail_vertices.size() != 449 or tail_indices.size() != 2604:
		_fail(world, "Triceratops tail must retain 16×28 indexed rings, an open root and a capped tip.")
		return
	if not _verify_shared_boundary(world, first_body, first_pivot, first_tail):
		return
	if not _verify_shared_boundary(world, second_body, second_pivot, second_tail):
		return

	print("Triceratops tail boundary regression passed: both scaled/yawed animals share an exact 28-vertex open boundary with matched normals, bounded sway and per-animal hide materials.")
	world.free()
	quit(0)


func _verify_shared_boundary(world: Node3D, body: MeshInstance3D, pivot: Node3D, tail: MeshInstance3D) -> bool:
	if body.mesh == null or tail.mesh == null:
		_fail(world, "Pelvis and tail must both have generated meshes.")
		return false
	var body_arrays := body.mesh.surface_get_arrays(0)
	var tail_arrays := tail.mesh.surface_get_arrays(0)
	var body_vertices: PackedVector3Array = body_arrays[Mesh.ARRAY_VERTEX]
	var body_normals: PackedVector3Array = body_arrays[Mesh.ARRAY_NORMAL]
	var tail_vertices: PackedVector3Array = tail_arrays[Mesh.ARRAY_VERTEX]
	var tail_normals: PackedVector3Array = tail_arrays[Mesh.ARRAY_NORMAL]
	var body_rear_z := body.mesh.get_aabb().end.z
	if absf(body_rear_z - pivot.position.z) > 0.0001 or pivot.position.distance_to(Vector3(0.0, 1.32, 1.50)) > 0.0001:
		_fail(world, "The open pelvis ring and animated tail root must occupy the same authored plane.")
		return false

	var body_ring_count := 0
	for vertex in body_vertices:
		if absf(vertex.z - body_rear_z) <= 0.0001:
			body_ring_count += 1
	if body_ring_count != 28:
		_fail(world, "The body must terminate in exactly 28 open boundary vertices.")
		return false

	var tail_root_count := 0
	for tail_index in range(tail_vertices.size()):
		var tail_vertex: Vector3 = tail_vertices[tail_index]
		if absf(tail_vertex.z) > 0.0001:
			continue
		tail_root_count += 1
		if tail_vertex.length_squared() < 0.000001:
			_fail(world, "The tail root must not contain a planar center cap.")
			return false
		var body_target := tail_vertex + pivot.position
		var body_match := -1
		for body_index in range(body_vertices.size()):
			if body_vertices[body_index].distance_squared_to(body_target) <= 0.00000001:
				body_match = body_index
				break
		if body_match < 0:
			_fail(world, "Every open tail-root vertex must exactly match a pelvis boundary vertex.")
			return false
		if body_normals[body_match].dot(tail_normals[tail_index]) < 0.9999:
			_fail(world, "Pelvis and tail boundary normals must be averaged to the same direction.")
			return false
	if tail_root_count != 28:
		_fail(world, "The tail must terminate in exactly 28 open boundary vertices.")
		return false
	return true


func _fail(world: Node3D, message: String) -> void:
	if is_instance_valid(world):
		world.free()
	push_error(message)
	quit(1)
