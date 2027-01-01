extends SceneTree

func _initialize() -> void:
	var world := Node3D.new()
	world.set_script(load("res://scripts/world.gd"))
	world.call("_make_triceratops", Vector3.ZERO, 1.0, 0.0)
	var animal := world.get_child(0) as Node3D
	var body := animal.get_node_or_null("TriceratopsBody") as MeshInstance3D
	if body == null or body.mesh == null:
		_fail(world, "Limb-emergence regression requires the live triceratops barrel mesh.")
		return
	var body_vertices: PackedVector3Array = body.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	var pivots := animal.find_children("TriceratopsLegPivot_*", "Node3D", true, false)
	if pivots.size() != 4:
		_fail(world, "The integrated shoulder/hip test must inspect all four live limb pivots.")
		return
	var checked := 0
	var minimum_margin := INF
	for node in pivots:
		var pivot := node as Node3D
		if absf(absf(pivot.position.x) - 0.60) > 0.0001:
			_fail(world, "Triceratops limb roots must use the revised under-barrel attachment line.")
			return
		var front_leg := pivot.position.z < 0.0
		var expected_root_z := -0.86 if front_leg else 0.45
		if absf(pivot.position.z - expected_root_z) > 0.0001:
			_fail(world, "Triceratops hind roots must sit beneath the broad pelvic barrel, not on its taper; leg=%s z=%.3f expected=%.3f." % [pivot.name, pivot.position.z, expected_root_z])
			return
		var leg_mass := pivot.get_node_or_null("TriceratopsLegMass") as MeshInstance3D
		if leg_mass == null or leg_mass.mesh == null:
			_fail(world, "Every limb pivot must retain its authored continuous loft.")
			return
		var leg_vertices: PackedVector3Array = leg_mass.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
		var proximal_cap_center_present := false
		for vertex in leg_vertices:
			if vertex.distance_to(Vector3(0.0, 0.04, 0.0)) < 0.0001:
				proximal_cap_center_present = true
				break
		if proximal_cap_center_present:
			_fail(world, "Buried proximal limb ring must stay open; a cap center creates a visible flat plate at the torso intersection.")
			return
		var root_radius := _root_radius_x(leg_vertices)
		var minimum_root := 0.30 if front_leg else 0.34
		if root_radius < minimum_root:
			_fail(world, "The proximal limb root was narrowed; retain the broad fore/hind attachment volume.")
			return
		if absf(pivot.position.y - 1.12) > 0.0001 or pivot.scale.y < 0.75 or pivot.scale.y > 2.5:
			_fail(world, "Limb root must stay anchored at the shoulder/hip datum while vertical reach adapts to terrain; leg=%s pivot_y=%.4f scale_y=%.4f." % [pivot.name, pivot.position.y, pivot.scale.y])
			return
		var root_top_y := pivot.position.y + 0.04 * pivot.scale.y
		var body_half_width := _body_slice_half_width(body_vertices, pivot.position.z, root_top_y)
		if body_half_width <= 0.0:
			_fail(world, "The shoulder/hip barrel must cover the limb-root cap; leg=%s pivot=%s cap_y=%.4f body_slice_half_width=%.4f m." % [pivot.name, str(pivot.position), root_top_y, body_half_width])
			return
		var body_indices: PackedInt32Array = body.mesh.surface_get_arrays(0)[Mesh.ARRAY_INDEX]
		var cap_checks := _verify_root_cap_inside_body(body_vertices, body_indices, leg_vertices, pivot)
		if cap_checks < 12:
			_fail(world, "Every proximal cap perimeter must be sampled against the torso loft; leg=%s checked=%d." % [pivot.name, cap_checks])
			return
		var margin := body_half_width - absf(pivot.position.x) - root_radius
		minimum_margin = minf(minimum_margin, margin)
		if margin < 0.045:
			_fail(world, "Limb-root cap must remain buried at least 45 mm inside the shoulder/hip shell; leg=%s pivot=%s measured margin %.3f m." % [pivot.name, str(pivot.position), margin])
			return
		checked += 1
	if checked != 4:
		_fail(world, "All four fore/hind limb roots must pass the body-envelope overlap check.")
		return
	print("Triceratops limb emergence regression passed: four broad roots remain embedded beneath the lofted shoulder/hip shell; minimum measured margin %.3f m." % minimum_margin)
	world.free()
	quit(0)


func _verify_root_cap_inside_body(body_vertices: PackedVector3Array, body_indices: PackedInt32Array, leg_vertices: PackedVector3Array, pivot: Node3D) -> int:
	var checked := 0
	var cap_vertex_index := 0
	for vertex in leg_vertices:
		if absf(vertex.y - 0.04) > 0.0001:
			cap_vertex_index += 1
			continue
		var body_local: Vector3 = pivot.transform * vertex
		var x_bounds := _body_cross_section_x_bounds(body_vertices, body_indices, body_local.y, body_local.z)
		if x_bounds.x >= x_bounds.y:
			push_error("No torso triangle intersects proximal cap sample: leg=%s vertex=%d local=%s bounds=%s" % [pivot.name, cap_vertex_index, str(body_local), str(x_bounds)])
			return 0
		const SURFACE_CLEARANCE := 0.01
		if body_local.x <= x_bounds.x + SURFACE_CLEARANCE or body_local.x >= x_bounds.y - SURFACE_CLEARANCE:
			push_error("Proximal cap sample is outside torso envelope: leg=%s vertex=%d local=%s bounds=%s clearance=%.3f" % [pivot.name, cap_vertex_index, str(body_local), str(x_bounds), SURFACE_CLEARANCE])
			return 0
		checked += 1
		cap_vertex_index += 1
	return checked


func _body_cross_section_x_bounds(vertices: PackedVector3Array, indices: PackedInt32Array, target_y: float, target_z: float) -> Vector2:
	var minimum_x := INF
	var maximum_x := -INF
	var point := Vector2(target_y, target_z)
	for triangle in range(0, indices.size(), 3):
		var a: Vector3 = vertices[indices[triangle]]
		var b: Vector3 = vertices[indices[triangle + 1]]
		var c: Vector3 = vertices[indices[triangle + 2]]
		var a2 := Vector2(a.y, a.z)
		var b2 := Vector2(b.y, b.z)
		var c2 := Vector2(c.y, c.z)
		var denominator := (b2 - a2).cross(c2 - a2)
		if absf(denominator) <= 0.0000001:
			continue
		var weight_b := (point - a2).cross(c2 - a2) / denominator
		var weight_c := (b2 - a2).cross(point - a2) / denominator
		var weight_a := 1.0 - weight_b - weight_c
		if weight_a < -0.00001 or weight_b < -0.00001 or weight_c < -0.00001:
			continue
		var intersection_x := a.x * weight_a + b.x * weight_b + c.x * weight_c
		minimum_x = minf(minimum_x, intersection_x)
		maximum_x = maxf(maximum_x, intersection_x)
	return Vector2(minimum_x, maximum_x)


func _root_radius_x(vertices: PackedVector3Array) -> float:
	var extent := 0.0
	for vertex in vertices:
		if absf(vertex.y - 0.04) <= 0.0001:
			extent = maxf(extent, absf(vertex.x))
	return extent


func _body_slice_half_width(vertices: PackedVector3Array, target_z: float, target_y: float) -> float:
	var nearest_z := 0.0
	var nearest_distance := INF
	for vertex in vertices:
		var distance := absf(vertex.z - target_z)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_z = vertex.z
	var ring: Array[Vector3] = []
	for vertex in vertices:
		if absf(vertex.z - nearest_z) <= 0.001:
			ring.append(vertex)
	if ring.size() < 24:
		return -1.0
	var center_y := 0.0
	var min_y := INF
	var max_y := -INF
	var half_width := 0.0
	for vertex in ring:
		center_y += vertex.y
		min_y = minf(min_y, vertex.y)
		max_y = maxf(max_y, vertex.y)
		half_width = maxf(half_width, absf(vertex.x))
	center_y /= float(ring.size())
	var half_height := (max_y - min_y) * 0.5
	if half_height <= 0.0001:
		return -1.0
	var normalized_height := (target_y - center_y) / half_height
	if absf(normalized_height) >= 1.0:
		return 0.0
	return half_width * sqrt(maxf(0.0, 1.0 - normalized_height * normalized_height))


func _fail(world: Node3D, message: String) -> void:
	if is_instance_valid(world):
		world.free()
	push_error(message)
	quit(1)
