extends SceneTree

func _initialize() -> void:
	var world := Node3D.new()
	world.set_script(load("res://scripts/world.gd"))
	var tyrannosaur_body := world.call("_make_tyrannosaur_body_mesh") as ArrayMesh
	var tyrannosaur_leg := world.call("_make_tyrannosaur_leg_mesh") as ArrayMesh
	var triceratops_front := world.call("_make_triceratops_leg_mesh", true) as ArrayMesh
	var triceratops_hind := world.call("_make_triceratops_leg_mesh", false) as ArrayMesh
	if tyrannosaur_body == null or tyrannosaur_leg == null or triceratops_front == null or triceratops_hind == null:
		_fail(world, "All dinosaur body and limb loft generators must return meshes.")
		return
	if not _verify_ring_normals(world, tyrannosaur_body, 2, 0.38, 24, "tyrannosaur torso"):
		return
	if not _verify_ring_normals(world, tyrannosaur_leg, 1, -0.18, 20, "tyrannosaur hind leg"):
		return
	if not _verify_ring_normals(world, triceratops_front, 1, -0.34, 20, "triceratops foreleg"):
		return
	if not _verify_ring_normals(world, triceratops_hind, 1, -0.34, 20, "triceratops hind leg"):
		return
	print("Dinosaur loft smoothing regression passed: adjacent shared-ring normals remain continuous across both species.")
	world.free()
	quit(0)


func _verify_ring_normals(world: Node3D, mesh: ArrayMesh, ring_axis: int, ring_coordinate: float, expected_count: int, label: String) -> bool:
	var arrays := mesh.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var ring_vertices: Array[Dictionary] = []
	var center := Vector3.ZERO
	for vertex_index in range(vertices.size()):
		var vertex: Vector3 = vertices[vertex_index]
		var coordinate := vertex.z if ring_axis == 2 else vertex.y
		if absf(coordinate - ring_coordinate) <= 0.0001:
			center += vertex
			ring_vertices.append({"index": vertex_index, "vertex": vertex})
	if ring_vertices.size() != expected_count:
		_fail(world, "%s must expose exactly %d shared vertices on its inspected ring." % [label, expected_count])
		return false
	center /= float(ring_vertices.size())
	var ordered: Array[Dictionary] = []
	for entry in ring_vertices:
		var vertex: Vector3 = entry["vertex"]
		var delta := vertex - center
		var angle := atan2(delta.y, delta.x) if ring_axis == 2 else atan2(delta.z, delta.x)
		ordered.append({"angle": angle, "normal": normals[int(entry["index"])]})
	ordered.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return float(a["angle"]) < float(b["angle"])
	)
	for index in range(ordered.size()):
		var current: Vector3 = ordered[index]["normal"]
		var next: Vector3 = ordered[(index + 1) % ordered.size()]["normal"]
		if current.dot(next) < 0.70:
			_fail(world, "%s has a hard normal break between adjacent vertices of one loft ring." % label)
			return false
	return true


func _fail(world: Node3D, message: String) -> void:
	if is_instance_valid(world):
		world.free()
	push_error(message)
	quit(1)
