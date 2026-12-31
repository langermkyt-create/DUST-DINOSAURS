extends SceneTree

func _initialize() -> void:
	var world := Node3D.new()
	world.set_script(load("res://scripts/world.gd"))
	var front_mesh := world.call("_make_triceratops_leg_mesh", true) as ArrayMesh
	var hind_mesh := world.call("_make_triceratops_leg_mesh", false) as ArrayMesh
	if front_mesh == null or hind_mesh == null:
		_fail(world, "Fore and hind leg generators must both return meshes.")
		return
	var leg_meshes: Array[ArrayMesh] = [front_mesh, hind_mesh]
	for leg_mesh in leg_meshes:
		if leg_mesh.get_surface_count() != 1:
			_fail(world, "Each triceratops limb must be one continuous lofted surface.")
			return
		var arrays: Array = leg_mesh.surface_get_arrays(0)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
		var bounds: AABB = leg_mesh.get_aabb()
		if vertices.size() != 321 or indices.size() != 1860 or normals.size() != vertices.size():
			_fail(world, "Triceratops leg loft must weld 16×20 ring vertices, keep the buried proximal ring open, and preserve 620 side/distal-cap triangles.")
			return
		if bounds.size.x < 0.60 or bounds.size.y < 1.10 or bounds.size.z < 0.70:
			_fail(world, "Triceratops fore/hind loft bounds must retain a broad limb, full 1.16 m vertical profile and grounded foot; measured=%s." % str(bounds.size))
			return
		if absf(bounds.position.y + 1.12) > 0.035:
			_fail(world, "Triceratops leg sole must terminate at the authored ground-contact plane.")
			return
		if bounds.position.z > -0.65 or bounds.end.z < 0.30:
			_fail(world, "Triceratops foot loft must retain a forward weight-bearing pad and a continuous heel; measured Z bounds=%s." % str(bounds))
			return
		for index in indices:
			if index < 0 or index >= vertices.size():
				_fail(world, "Triceratops leg index buffer references a missing vertex.")
				return
		for triangle in range(0, indices.size(), 3):
			var a: Vector3 = vertices[indices[triangle]]
			var b: Vector3 = vertices[indices[triangle + 1]]
			var c: Vector3 = vertices[indices[triangle + 2]]
			if (b - a).cross(c - a).length_squared() <= 0.00000001:
				_fail(world, "Triceratops leg loft contains a degenerate indexed triangle.")
				return
		for normal in normals:
			if not normal.is_finite() or absf(normal.length() - 1.0) > 0.03:
				_fail(world, "Indexed triceratops leg normals must remain finite and normalized.")
				return
		var root_extent := _max_abs_x_in_height_band(vertices, -0.015, 0.055)
		var emergence_extent := _max_abs_x_in_height_band(vertices, -0.085, -0.005)
		if root_extent < 0.30 or root_extent > 0.36 or emergence_extent < root_extent - 0.025 or emergence_extent > 0.37:
			_fail(world, "Triceratops proximal root/emergence widths must remain continuous; root_x=%.3f m emergence_x=%.3f m." % [root_extent, emergence_extent])
			return
	var pivot := Node3D.new()
	var hide := StandardMaterial3D.new()
	var horn := StandardMaterial3D.new()
	world.call("_build_triceratops_toes", pivot, hide, horn)
	var toe_pads := 0
	var claws := 0
	for child in pivot.get_children():
		if child.name.begins_with("TriceratopsToePad_"):
			toe_pads += 1
		elif child.name.begins_with("TriceratopsToeClaw_"):
			claws += 1
	if toe_pads != 3 or claws != 3:
		_fail(world, "Each triceratops foot must retain three toe pads and three tapered claws.")
		return
	# Exercise multiple real terrain offsets at each herd scale. Every case is
	# deliberately inside the solver's clamp so sole contact must be exact.
	var terrain_cases: Array[Vector2] = [
		Vector2(0.37, -0.18),
		Vector2(0.20, -0.25),
		Vector2(0.80, 0.00)
	]
	for size in [0.66, 0.78, 1.0]:
		for terrain_case in terrain_cases:
			var root_height := terrain_case.x
			var ground_height := terrain_case.y
			var pivot_y: float = float(world.call("_triceratops_leg_pivot_y", root_height, ground_height, size))
			var reach_scale: float = float(world.call("_triceratops_leg_vertical_scale", root_height, ground_height, size))
			var sole_world_y: float = root_height + (pivot_y - 1.12 * reach_scale) * size
			if absf(pivot_y - 1.12) > 0.0001 or reach_scale < 0.75 or reach_scale > 2.5:
				_fail(world, "Triceratops proximal cap must remain anchored while terrain reach stays within safe bounds; scale=%.2f root=%.3f ground=%.3f reach=%.3f." % [size, root_height, ground_height, reach_scale])
				return
			if absf(sole_world_y - ground_height) > 0.0001:
				_fail(world, "Triceratops vertical reach solver must preserve sole contact; scale=%.2f root=%.3f ground=%.3f sole=%.3f." % [size, root_height, ground_height, sole_world_y])
				return
	# The solver deliberately clamps extreme discontinuities. Verify both
	# limits explicitly and do not falsely demand impossible exact contact.
	for extreme_case in [Vector2(4.0, -4.0), Vector2(-4.0, 4.0)]:
		var extreme_scale: float = float(world.call("_triceratops_leg_vertical_scale", extreme_case.x, extreme_case.y, 1.0))
		var expected_limit := 2.5 if extreme_case.x > extreme_case.y else 0.75
		if absf(extreme_scale - expected_limit) > 0.0001:
			_fail(world, "Extreme terrain reach must clamp deterministically; root=%.2f ground=%.2f measured=%.3f expected=%.2f." % [extreme_case.x, extreme_case.y, extreme_scale, expected_limit])
			return
	# Invalid animal scales are rejected with a neutral, finite transform.
	for invalid_scale in [0.0, -0.5]:
		var safe_scale: float = float(world.call("_triceratops_leg_vertical_scale", 0.4, -0.2, invalid_scale))
		if not is_finite(safe_scale) or absf(safe_scale - 1.0) > 0.0001:
			_fail(world, "Degenerate animal scales must not produce an unbounded terrain reach; input=%.2f result=%.4f." % [invalid_scale, safe_scale])
			return
	# At a fixed world-space height difference, smaller herd animals need
	# greater local scale. Check the solver against its dimensional formula.
	for size in [0.66, 0.78, 1.0]:
		var reach: float = float(world.call("_triceratops_leg_vertical_scale", 0.4, -0.2, size))
		var expected_local_drop: float = 1.12 + 0.6 / size
		var expected_reach: float = expected_local_drop / 1.12
		var reconstructed_world_drop: float = (1.12 * reach) * size
		if not is_finite(reach) or reach < 0.75 or reach > 2.5:
			_fail(world, "Terrain reach must remain finite and within the authored clamp; size=%.2f measured=%.4f." % [size, reach])
			return
		if absf(reach - expected_reach) > 0.0001 or absf(reconstructed_world_drop - (1.12 * size + 0.6)) > 0.0001:
			_fail(world, "Terrain reach must preserve the world-space height delta after local scaling; size=%.2f measured=%.4f expected=%.4f reconstructed_drop=%.4f." % [size, reach, expected_reach, reconstructed_world_drop])
			return
	print("Triceratops leg regression passed: fore/hind lofts, toe/claw geometry, nine exact-contact cases, both reach clamps and scale-invariant world-space reach.")
	pivot.free()
	world.free()
	quit(0)

func _max_abs_x_in_height_band(vertices: PackedVector3Array, minimum_y: float, maximum_y: float) -> float:
	var extent := 0.0
	for vertex in vertices:
		if vertex.y >= minimum_y and vertex.y <= maximum_y:
			extent = maxf(extent, absf(vertex.x))
	return extent


func _fail(world: Node3D, message: String) -> void:
	if is_instance_valid(world):
		world.free()
	push_error(message)
	quit(1)
