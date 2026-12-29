extends SceneTree

var world_under_test: Node3D

func _initialize() -> void:
	world_under_test = Node3D.new()
	world_under_test.set_script(load("res://scripts/world.gd"))
	var route: Array = world_under_test.call("_preview_route")
	if route.size() != 19:
		_fail("Preview route must preserve all 19 authored town, sandstone, interior, herd, and predator stops.")
		return

	var waypoints: Dictionary = {}
	var total_duration := 0.0
	for entry in route:
		if not entry is Dictionary:
			_fail("Every preview route entry must be a dictionary.")
			return
		var waypoint: Dictionary = entry
		var waypoint_id := str(waypoint.get("id", ""))
		if waypoint_id.is_empty() or waypoints.has(waypoint_id):
			_fail("Preview waypoint IDs must be present and unique.")
			return
		if not waypoint.get("position") is Vector3 or not waypoint.get("target") is Vector3:
			_fail("Each preview waypoint must define a world position and an aim target.")
			return
		var duration: float = waypoint.get("duration", 0.0)
		if duration <= 0.0:
			_fail("Preview waypoint durations must be positive.")
			return
		var position: Vector3 = waypoint["position"]
		var target: Vector3 = waypoint["target"]
		var camera_origin := position + Vector3.UP * 1.58
		var aim: Vector2 = world_under_test.call("_preview_aim", camera_origin, target)
		var desired_horizontal := Vector3(target.x - camera_origin.x, 0.0, target.z - camera_origin.z).normalized()
		var camera_forward := Vector3.FORWARD.rotated(Vector3.UP, aim.x)
		if camera_forward.dot(desired_horizontal) < 0.995:
			_fail("Preview yaw must point toward each waypoint's authored landmark.")
			return
		if absf(aim.x) > PI + 0.001 or absf(aim.y) > 1.2:
			_fail("Preview aim angles must remain within the camera's valid range.")
			return
		waypoints[waypoint_id] = waypoint
		total_duration += duration

	for required_id in ["town_establishing", "main_street", "saloon_approach", "saloon_interior", "saloon_exit", "town_street_clearance", "town_north_exit", "rock_far_lod", "rock_close", "west_ridge_approach", "herd_approach", "herd_close", "herd_tail_close", "herd_limb_close", "herd_clearance", "south_detour", "tyrannosaur_vista", "return_overlook", "town_return"]:
		if not waypoints.has(required_id):
			_fail("Preview route is missing required landmark: " + required_id)
			return

	var rock_center := Vector2(-96.0, 72.0)
	var rock_far_position: Vector3 = waypoints["rock_far_lod"]["position"]
	var rock_close_position: Vector3 = waypoints["rock_close"]["position"]
	var rock_far_distance := Vector2(rock_far_position.x, rock_far_position.z).distance_to(rock_center)
	var rock_close_distance := Vector2(rock_close_position.x, rock_close_position.z).distance_to(rock_center)
	if absf(rock_far_distance - 152.0) > 0.1:
		_fail("Far sandstone waypoint must remain 152 m from the fixed outcrop.")
		return
	if rock_far_distance <= 132.0 * 1.1:
		_fail("Far sandstone waypoint must sit beyond the 1.1-scale near-mesh visibility range.")
		return
	if absf(rock_close_distance - 21.0) > 0.1:
		_fail("Near sandstone waypoint must hold a 21 m camera distance from the outcrop center.")
		return
	if rock_close_distance >= 132.0 * 1.1:
		_fail("Near sandstone waypoint must remain inside the near-mesh visibility range.")
		return
	var expected_rock_target := Vector3(-91.5,
		float(world_under_test.call("_terrain_height", Vector2(-96.0, 72.0))) + 4.8, 72.0)
	if waypoints["rock_close"]["target"].distance_to(expected_rock_target) > 0.1:
		_fail("Near sandstone waypoint must frame the upper east ledges, not the ground behind the rock.")
		return
	var rock_far_index := -1
	var rock_close_index := -1
	var west_ridge_index := -1
	for index in range(route.size()):
		var waypoint_id := str(route[index]["id"])
		if waypoint_id == "rock_far_lod":
			rock_far_index = index
		elif waypoint_id == "rock_close":
			rock_close_index = index
		elif waypoint_id == "west_ridge_approach":
			west_ridge_index = index
	if rock_far_index < 0 or rock_close_index != rock_far_index + 1 or west_ridge_index != rock_close_index + 1:
		_fail("The fixed rock LOD check must move far-to-near before rejoining the west ridge route.")
		return

	var saloon_approach: Vector3 = waypoints["saloon_approach"]["position"]
	var saloon_interior: Vector3 = waypoints["saloon_interior"]["position"]
	var saloon_exit: Vector3 = waypoints["saloon_exit"]["position"]
	if absf(saloon_approach.x + 12.0) > 0.05 or absf(saloon_interior.x + 12.0) > 0.05:
		_fail("Saloon interior route must stay centered on the open front doorway.")
		return
	if absf(saloon_approach.z - 0.5) > 0.05:
		_fail("Saloon approach must hold 8 m or more from the facade so the full signboard fits in frame.")
		return
	var approach_target: Vector3 = waypoints["saloon_approach"]["target"]
	var approach_distance := Vector2(saloon_approach.x - approach_target.x,
		saloon_approach.z - approach_target.z).length()
	if approach_distance < 8.0:
		_fail("Saloon approach must preserve a wide full-facade framing distance.")
		return
	var expected_approach_target := Vector3(-12.0,
		float(world_under_test.call("_terrain_height", Vector2(-12.0, -12.0))) + 2.35, -8.25)
	if waypoints["saloon_approach"]["target"].distance_to(expected_approach_target) > 0.1:
		_fail("Saloon approach must frame the centered doorway before entering the room.")
		return
	if saloon_interior.z > -9.5 or saloon_interior.z < -11.5:
		_fail("Saloon interior camera must remain inside the room, behind the doorway.")
		return
	if saloon_exit.distance_to(saloon_approach) > 0.1:
		_fail("Saloon exit must return through the same centered doorway.")
		return
	var street_clearance: Vector3 = waypoints["town_street_clearance"]["position"]
	if absf(street_clearance.x) > 0.05 or street_clearance.z > -1.0 or street_clearance.z < -3.0:
		_fail("Saloon exit must rejoin the open main street before the northbound route.")
		return
	var expected_bar_target := Vector3(-12.0,
		float(world_under_test.call("_terrain_height", Vector2(-12.0, -12.0))) + 2.7, -13.8)
	if waypoints["saloon_interior"]["target"].distance_to(expected_bar_target) > 0.1:
		_fail("Saloon interior camera must frame the back bar and mirror, not the exterior street.")
		return
	if not _route_avoids_buildings(route):
		_fail("Preview camera route must avoid building walls and use only the centered saloon doorway.")
		return
	if not _route_approaches_tail_side_safely(route):
		_fail("The transition from the head shot to the tail-root side shot must stay clear of the herd and preserve safe framing.")
		return
	if not _route_approaches_limb_safely(route):
		_fail("The transition from the tail-root shot to the limb-emergence view must remain outside the herd safety radii.")
		return
	if not _route_exits_herd_safely(route):
		_fail("The final herd close-up must leave the nearest animal monotonically and keep clear of the other herd members.")
		return
	if not _route_avoids_herd_after_close(route):
		_fail("Preview camera route must detour around the herd after its intentional close-up.")
		return
	if waypoints["herd_clearance"]["position"].distance_to(Vector3(-52.0, waypoints["herd_clearance"]["position"].y, -45.0)) > 0.1:
		_fail("Herd clearance waypoint must move west of the animals before the southbound leg.")
		return
	var predator_bearing := Vector2(70.0, -112.0).angle()
	if not bool(world_under_test.call("_is_predator_sightline", predator_bearing)):
		_fail("Predator vista must reserve an open sector through the distant mesa ring.")
		return
	if bool(world_under_test.call("_is_predator_sightline", predator_bearing + 0.6)):
		_fail("Predator sightline opening must remain a focused corridor, not remove the whole mesa ring.")
		return

	var herd_target: Vector3 = waypoints["herd_close"]["target"]
	var expected_head_height: float = float(world_under_test.call("_terrain_height", Vector2(-31.0, -52.0))) + 1.95
	if herd_target.distance_to(Vector3(-31.0, expected_head_height, -54.2)) > 0.1:
		_fail("Herd close-up must aim at the lead triceratops head, not the center of the family group.")
		return
	var herd_position: Vector3 = waypoints["herd_close"]["position"]
	var herd_distance := Vector2(herd_position.x + 31.0, herd_position.z + 52.0).length()
	if herd_distance < 5.5 or herd_distance > 7.5:
		_fail("Triceratops head close-up must hold a safe 5.5–7.5 m framing distance.")
		return
	var tail_close: Dictionary = waypoints["herd_tail_close"]
	var expected_tail_root := Vector3(-31.0,
		float(world_under_test.call("_terrain_height", Vector2(-31.0, -52.0))) + 1.32, -50.50)
	if tail_close["target"].distance_to(expected_tail_root) > 0.1:
		_fail("Tail-root close-up must aim at the lead animal's authored pelvis/tail pivot, not the head or group center.")
		return
	var tail_camera_distance: float = tail_close["position"].distance_to(expected_tail_root)
	if tail_camera_distance < 5.5 or tail_camera_distance > 7.5:
		_fail("Tail-root close-up must retain a 5.5–7.5 m side-view framing distance.")
		return
	var limb_close: Dictionary = waypoints["herd_limb_close"]
	var expected_limb_root := Vector3(-31.60,
		float(world_under_test.call("_terrain_height", Vector2(-31.0, -52.0))) + 1.05, -52.86)
	if limb_close["target"].distance_to(expected_limb_root) > 0.1:
		_fail("Limb-emergence close-up must aim at the lead animal's near forelimb root beneath the shoulder barrel.")
		return
	var limb_camera_distance := Vector2(limb_close["position"].x + 31.0, limb_close["position"].z + 52.0).length()
	if limb_camera_distance < 5.5 or limb_camera_distance > 7.5:
		_fail("Limb-emergence camera must hold a safe 5.5–7.5 m west-side three-quarter view.")
		return
	var predator_position: Vector3 = waypoints["tyrannosaur_vista"]["position"]
	var predator_distance := Vector2(predator_position.x - 70.0, predator_position.z + 112.0).length()
	if predator_distance < 20.0 or predator_distance > 27.0:
		_fail("Tyrannosaur vista camera must frame the authored animal from 20–27 m.")
		return
	var predator_target: Vector3 = waypoints["tyrannosaur_vista"]["target"]
	if predator_target.distance_to(Vector3(70.0, 5.2, -112.0)) > 0.1:
		_fail("Distant predator vista must aim at the authored tyrannosaur location.")
		return
	if total_duration < 27.25 or total_duration > 28.25:
		_fail("Preview route duration must remain inside the 27.75-second travel budget for the complete fixed-route CI capture.")
		return

	print("Preview route regression passed: ", route.size(),
		" unique stops, town + sandstone far/near LOD + walk-through saloon + triceratops head/tail/limb views + tyrannosaur, ",
		total_duration, " seconds of camera travel.")
	world_under_test.free()
	world_under_test = null
	quit(0)


func _route_approaches_tail_side_safely(route: Array) -> bool:
	var head_index := -1
	var tail_index := -1
	for index in range(route.size()):
		var waypoint_id := str(route[index]["id"])
		if waypoint_id == "herd_close":
			head_index = index
		elif waypoint_id == "herd_tail_close":
			tail_index = index
	if head_index < 0 or tail_index != head_index + 1:
		return false
	var herd_centers: Array[Vector2] = [Vector2(-31.0, -52.0), Vector2(-39.0, -59.0), Vector2(-23.0, -62.0)]
	var start: Vector3 = route[head_index]["position"]
	var finish: Vector3 = route[tail_index]["position"]
	for sample_index in range(21):
		var sample := start.lerp(finish, float(sample_index) / 20.0)
		var sample_xz := Vector2(sample.x, sample.z)
		var lead_distance := sample_xz.distance_to(herd_centers[0])
		if lead_distance < 5.5 or lead_distance > 7.5:
			return false
		for herd_index in range(1, herd_centers.size()):
			if sample_xz.distance_to(herd_centers[herd_index]) < 8.0:
				return false
	return true


func _route_approaches_limb_safely(route: Array) -> bool:
	var tail_index := -1
	var limb_index := -1
	for index in range(route.size()):
		var waypoint_id := str(route[index]["id"])
		if waypoint_id == "herd_tail_close":
			tail_index = index
		elif waypoint_id == "herd_limb_close":
			limb_index = index
	if tail_index < 0 or limb_index != tail_index + 1:
		return false
	var herd_centers: Array[Vector2] = [Vector2(-31.0, -52.0), Vector2(-39.0, -59.0), Vector2(-23.0, -62.0)]
	var start: Vector3 = route[tail_index]["position"]
	var finish: Vector3 = route[limb_index]["position"]
	for sample_index in range(21):
		var sample := start.lerp(finish, float(sample_index) / 20.0)
		var sample_xz := Vector2(sample.x, sample.z)
		var lead_distance := sample_xz.distance_to(herd_centers[0])
		if lead_distance < 5.5 or lead_distance > 7.5:
			return false
		for herd_index in range(1, herd_centers.size()):
			if sample_xz.distance_to(herd_centers[herd_index]) < 8.0:
				return false
	return true


func _route_exits_herd_safely(route: Array) -> bool:
	var limb_index := -1
	var clearance_index := -1
	for index in range(route.size()):
		var waypoint_id := str(route[index]["id"])
		if waypoint_id == "herd_limb_close":
			limb_index = index
		elif waypoint_id == "herd_clearance":
			clearance_index = index
	if limb_index < 0 or clearance_index != limb_index + 1:
		return false
	var herd_centers: Array[Vector2] = [
		Vector2(-31.0, -52.0),
		Vector2(-39.0, -59.0),
		Vector2(-23.0, -62.0)
	]
	var start: Vector3 = route[limb_index]["position"]
	var finish: Vector3 = route[clearance_index]["position"]
	var previous_distance := Vector2(start.x + 31.0, start.z + 52.0).length()
	for sample_index in range(1, 21):
		var sample := start.lerp(finish, float(sample_index) / 20.0)
		var sample_xz := Vector2(sample.x, sample.z)
		var lead_distance := sample_xz.distance_to(herd_centers[0])
		if lead_distance + 0.01 < previous_distance:
			return false
		previous_distance = lead_distance
		for herd_index in range(1, herd_centers.size()):
			if sample_xz.distance_to(herd_centers[herd_index]) < 8.0:
				return false
	return true


func _route_avoids_herd_after_close(route: Array) -> bool:
	var clearance_index := -1
	var predator_index := -1
	for index in range(route.size()):
		var waypoint_id := str(route[index]["id"])
		if waypoint_id == "herd_clearance":
			clearance_index = index
		elif waypoint_id == "tyrannosaur_vista":
			predator_index = index
	if clearance_index < 0 or predator_index <= clearance_index:
		return false
	var herd_centers: Array[Vector2] = [
		Vector2(-31.0, -52.0),
		Vector2(-39.0, -59.0),
		Vector2(-23.0, -62.0)
	]
	for segment_index in range(clearance_index, predator_index):
		var start: Vector3 = route[segment_index]["position"]
		var finish: Vector3 = route[segment_index + 1]["position"]
		for sample_index in range(21):
			var sample := start.lerp(finish, float(sample_index) / 20.0)
			var sample_xz := Vector2(sample.x, sample.z)
			for herd_center in herd_centers:
				if sample_xz.distance_to(herd_center) < 8.0:
					return false
	return true


func _route_avoids_buildings(route: Array) -> bool:
	var footprints: Array[Dictionary] = [
		{"center": Vector2(-12.0, -12.0), "half_size": Vector2(6.0, 5.0)},
		{"center": Vector2(12.0, -8.0), "half_size": Vector2(6.0, 5.0)},
		{"center": Vector2(-13.0, 12.0), "half_size": Vector2(6.0, 5.0)},
		{"center": Vector2(13.0, 16.0), "half_size": Vector2(6.0, 7.0)},
		{"center": Vector2(-30.0, -3.0), "half_size": Vector2(6.0, 5.0)},
		{"center": Vector2(31.0, 7.0), "half_size": Vector2(6.0, 5.0)}
	]
	for segment_index in range(route.size() - 1):
		var start_id := str(route[segment_index]["id"])
		var finish_id := str(route[segment_index + 1]["id"])
		var doorway_transition := (
			(start_id == "saloon_approach" and finish_id == "saloon_interior")
			or (start_id == "saloon_interior" and finish_id == "saloon_exit")
		)
		if doorway_transition:
			var doorway_start: Vector3 = route[segment_index]["position"]
			var doorway_finish: Vector3 = route[segment_index + 1]["position"]
			if absf(doorway_start.x + 12.0) > 0.05 or absf(doorway_finish.x + 12.0) > 0.05:
				return false
			continue
		var start: Vector3 = route[segment_index]["position"]
		var finish: Vector3 = route[segment_index + 1]["position"]
		for sample_index in range(21):
			var sample := start.lerp(finish, float(sample_index) / 20.0)
			for footprint in footprints:
				var center: Vector2 = footprint["center"]
				var half_size: Vector2 = footprint["half_size"]
				if absf(sample.x - center.x) < half_size.x and absf(sample.z - center.y) < half_size.y:
					return false
	return true

func _fail(message: String) -> void:
	if is_instance_valid(world_under_test):
		world_under_test.free()
		world_under_test = null
	push_error(message)
	quit(1)
