# Development progress

Last updated: 2026-11-29

## Quality target and evidence policy

Continue the Arizona 1897 vertical slice toward a measured, whole-game visual-quality target. Red Dead Redemption 2 is a visual reference only; no protected assets are copied. AAA status is **not achieved**. A successful import, headless launch, Windows export, or single attractive frame is not proof of AAA quality.

## 2026-11-16 development session

Inspected current `main` at `85c2f3ccda9288efdd31dc2550688009e344d9b2`, the latest 12 commits, both GitHub Actions workflows, recent validation/Windows runs, and open issues and pull requests. No open issues or pull requests were returned.

Three substantive geometry passes were completed:

1. **Continuous tyrannosaur torso/neck/skull loft** — replaced the coarse nine-section transition with Catmull–Rom interpolation at four subdivisions per authored interval. The resulting body has 33 longitudinal rings, 24 radial segments, 1,584 triangles and generated normals. The anatomy regression now requires at least 4,500 vertices and checks that the mesh is installed on the live animal.
2. **Unified tyrannosaur hind legs and feet** — replaced disconnected capsule/cylinder/heel pieces with a single closed loft per leg, carrying the thigh through the hock and foot. Three toe pads and claws remain on each foot. A new regression checks two continuous meshes, bounds, normals, and all six toe pads/claws. The first test attempt exposed Godot's automatic numeric suffixes on repeated sibling names; the test was corrected to count name prefixes.
3. **Closed triceratops frill plate** — added a back face and perimeter web to the scalloped fan, with restrained darker vertex tinting on the reverse and edge. A new regression verifies complete triangles, generated normals, broad silhouette and measurable thickness. Its first bounds threshold incorrectly assumed a full circular height; the test was corrected to the authored semicircular profile.

No third-party art assets were introduced. All geometry remains original and procedural.

## Verified checks

- Godot validation and Windows export workflow **#79** passed on `85c2f3cc`. Confirmed steps: project import/script parse; sandstone rock LOD/collision; cedar roof shingles; desert terrain/arroyo; tyrannosaur torso anatomy; tyrannosaur legs/feet; tapered dinosaur tails; closed triceratops frill; procedural dinosaur skin; preview route; headless main-scene launch; Windows x86_64 export.
- The new hind-leg regression passed: two lofted thigh-to-foot meshes, six toe pads and six claws.
- The new frill regression passed: closed plate geometry with generated normals and measured thickness.
- Windows Build workflow **#117** passed on the same commit. It produced a 48-second, 1280×720, 30 FPS gameplay preview and a Windows build artifact.
- The preview runtime trace completed all 11 authored camera landmarks: town establishing, main street, north exit, west ridge, herd approach/close/clearance, south detour, tyrannosaur vista, return overlook and town return.
- The 48-second video was decoded and visually inspected at representative timestamps. It clearly shows the settlement, triceratops group and tyrannosaur vista. It still reads as a simplified low-poly vertical slice; the triceratops torso/limbs and many props remain visibly primitive. The new mesh regressions prove geometry properties, not AAA visual quality.
- The preview host lacked `VK_KHR_surface` and fell back to Mesa llvmpipe/OpenGL 3. SSAO, SDFGI and SSIL were unavailable on that renderer. This is useful diagnostic capture evidence, not a target-GPU quality or performance measurement.

## 2026-11-17 development session — completed

Continued the triceratops anatomy blocker from the prior session. The work was developed in PR #1, then merged into `main` as merge commit `9244cb512b2bd36574d64c9646621b19e10cf6f3`. The final validated branch head was `e35edec3fab727a7761f0352fef7cebb43c72515`.

Three substantive passes were completed:

1. **Continuous torso shell** — replaced the triceratops capsule, shoulder sphere, hip sphere and belly primitive with a closed Catmull–Rom loft spanning shoulder, rib cage and pelvis. Added a regression for density, bounds and finite generated normals.
2. **Continuous legs and grounded soles** — replaced separate upper/lower cylinders with four closed lofts, distinct fore/hind profiles, three toe pads and tapered claws per foot. Each leg's neutral sole is aligned to terrain sampled beneath its actual foot point; diagonal gait amplitude is reduced to limit rod-like swinging. Added regressions for fore/hind geometry, toe/claw assembly and scale-aware sole-height solving.
3. **Watertight curved frill** — replaced the old planar front/back fan with a shallow convex two-face plate, outer web and sealed basal chord. The regression counts undirected triangle edges and requires every edge to be shared exactly twice.

All geometry is original and procedural; no third-party art assets were introduced. The test builders are isolated from full animal assembly, off-tree mesh generation skips live animation tweens, and focused tests have 30-second fail-fast limits. The validation workflow now rejects parser diagnostics instead of silently continuing.

## 2026-11-17 verified validation

- Godot validation and Windows export workflow **#90** passed on final branch head `e35edec3`.
- Godot 4.4.1 import and script parsing passed with parser diagnostics checked.
- New triceratops torso, fore/hind leg, toe/claw, scale-aware sole-contact and watertight-frill regressions passed.
- Existing sandstone rock LOD/collision, roof shingles, desert terrain/arroyo, tyrannosaur torso/legs/tail, procedural skin and preview-route regressions passed.
- Headless main-scene launch passed.
- Windows x86_64 export passed.
- Merge commit `9244cb51` is now on `main`. The post-merge Godot validation and Windows Build workflows (#91 and #119) were queued at the time of this log update.

The 17 Nov CI proves geometry properties, script validity, main-scene headless launch and Windows export. It does **not** prove final close-up appearance or target-GPU performance. No new post-merge gameplay capture has yet been visually inspected.

## Current blockers and next work

1. Inspect a fresh post-merge gameplay capture with a close view of the triceratops body, feet and frill. Do not infer visual quality from the mesh tests.
2. Improve the triceratops head/neck transition, eye sockets, horn roots, skin microdetail and natural gait while preserving the new continuous body/limb structure.
3. Continue the whole-world pass across architecture/interiors, plants, props, animal interactions, weather and lighting; prioritize coherent material response and remove visible placeholder forms.
4. Validate on a declared target GPU with reproducible resolution/settings and frame-time/memory measurements. The previous llvmpipe/OpenGL capture is not a target-hardware benchmark.
5. Build a representative fixed-camera scene set (desert, rock/vegetation, town/interior, animals/dinosaurs, weather/time-of-day) and obtain independent visual review against concrete RDR2 reference criteria.

AAA status remains **not achieved**. Continue from the new main HEAD, inspect post-merge CI/artifacts first, then proceed to the next triceratops close-up anatomy pass.


## 2026-11-17 second development pass — triceratops close-up refinement

Inspected \`main\` at \`45994d27da9e60d47f62253a2f9d54dfdee57779\`, the latest commits, both workflows, open issues and pull requests. No open issues or pull requests were present at the start of this pass. Main's Godot validation workflow \`#92\` and Windows Build \`#120\` had succeeded.

### Baseline visual review

Downloaded and decoded the 48-second \`1280×720, 30 FPS\` gameplay preview from Windows Build \`#120\`. Inspected a contact sheet at three-second intervals and individual frames of the settlement, herd and tyrannosaur vista. The preview is a real gameplay capture, but it remains a strongly stylized low-poly slice: the ground reads as a broad dark plane, cactus and rock silhouettes are simple, the town is largely exterior-only, and the triceratops still has visibly intersecting head masses. This confirms the head close-up is a worthwhile next target; it does not support an AAA claim. The capture host uses software rendering (Mesa llvmpipe/OpenGL 3), so it is not a target-GPU benchmark.

### Geometry and material passes

1. **Skull, jaw and neck transition** — replaced four intersecting skull/jaw spheres with separate closed Catmull–Rom lofts that overlap the existing torso shell deliberately. Added a shared head rig for the skull, jaw, frill and facial details, plus paired eye sockets and smaller eye layers.
2. **Horn anatomy** — replaced constant-radius rotated cylinders with curved, tapered, capped keratin tubes for the two brow horns and nasal horn. Added three hide-coloured root collars so the horn bases embed into the skull instead of floating above it.
3. **Skin response and gait** — added a high-frequency procedural relief signal, restrained derivative-based normal perturbation, micro-grain variation, roughness breakup and AO modulation. Reworked the four leg tweens so diagonal pairs share a cycle and opposing pairs start out of phase; added a restrained head nod and vertical breathing motion.
4. **Shading continuity correction** — indexed the new skull/jaw and horn surfaces before generating normals. This shares coincident ring vertices so the lofts shade smoothly rather than exposing every triangulation edge.

All new geometry is original and procedural; no third-party art assets were added.

### Regressions and CI

- Added \`tests/test_triceratops_head.gd\` for closed skull/jaw/horn topology, bounds, generated normals, eye sockets, horn counts and root collars.
- Added \`tests/test_triceratops_gait.gd\` for diagonal-pair synchronization and the four leg pivots.
- Extended \`tests/test_dinosaur_skin.gd\` to require procedural micro-relief, derivative normal perturbation, AO and a positive strength parameter.
- Added both new focused tests to \`.github/workflows/godot-validation.yml\`.
- The first head test attempts exposed a test-only issue: Godot automatically suffixes duplicate sibling names. The regression was corrected to count name prefixes. The subsequent final branch validation **#99** passed import/parser checks, all triceratops and existing world regressions, preview-route validation, headless main-scene launch and Windows x86_64 export.

The passing validation is on PR branch \`f05491878dd73d488d7eb7bd4b465f814b45e2b7\`, not yet on \`main\`. A fresh post-change gameplay capture has not yet been generated or visually inspected. The merge should trigger the Windows Build workflow; inspect that artifact before claiming a visible improvement.

### Current blockers and next work

1. Review the fresh post-merge capture at close range to confirm the head, eye sockets, horn roots, smooth normals and gait read correctly in the rendered game.
2. Continue the whole-world quality pass: remove the large flat-looking ground read, improve rock/cactus material breakup and silhouette variation, and add an actual interior route/control scene rather than assuming the exterior town proves interior quality.
3. Improve dinosaur skin/eye close-ups and foot-ground interaction based on the new rendered capture.
4. Add reproducible fixed-camera scenes for desert, rocks/vegetation, town/interior, animals/dinosaurs and weather/time-of-day.
5. Obtain target-GPU measurements and independent visual review against specific RDR2 criteria. The current llvmpipe capture cannot establish target-hardware quality or performance.

AAA status remains **not achieved**. Continue from the merged head, inspect the new Windows Build preview first, then choose the next highest-impact world-level blocker.


## 2026-11-17 third development pass — evidence-route close-up

The post-merge Windows Build \`#121\` completed successfully and produced a fresh 48-second \`1280×720, 30 FPS\` preview on main \`e8b4b0f2\`. I decoded the video and inspected a 3-second contact sheet plus the triceratops close-up crop. The new head/eye/horn work is present in the scene, but the existing \`herd_close\` camera still framed the family from roughly 10.8 m and aimed at the herd center. At 1280×720, the new anatomy was not large enough on screen to evaluate reliably.

To make the next visual check meaningful, the preview route now moves to a 6.3 m west-flank shot and aims at the lead triceratops head. The next camera segment is tested to move monotonically away from that animal while remaining at least 8 m from the other family members; the southbound route then resumes after the explicit clearance point. The route duration is unchanged.

The focused preview-route regression and the full Godot validation workflow **#102** passed on branch commit \`9ee3472f25a96ddb644446e0890cf7addb972002\`. This is a camera/evidence improvement only. It does not change the dinosaur mesh and does not establish visual quality. The post-merge Windows Build must produce another capture, which must be inspected at the new head close-up before the next art decision.

AAA status remains **not achieved**. Next: merge after checks, inspect the new close-up capture, then continue from the actual rendered result.


## 2026-11-18 development pass 1 — Arizona basin and arroyo landform

Reviewed main `a0cdfe4a`, the latest Godot/Windows workflows, open issues and pull requests (none open), and inspected the successful Windows Build #122 gameplay capture at native 1280×720 frames. The real capture shows the current ground reading as a nearly uniform dark plane with too little large-scale relief; scattered rocks and plants appear to sit on a visually flat basin.

Changed `scripts/world.gd` to raise the terrain grid from 224 to 256 segments (about 2.0 m spacing across the 520 m field) and replaced the very low-amplitude height blend with overlapping basin undulation, dune fields, fine wind ripples, and a deeper, wider winding arroyo with raised shoulders. The visible mesh and trimesh collision still come from the same height function, and all building, plant, rock and animal placement continues to sample that same function.

Expanded `tests/test_terrain_relief.gd` to check basin elevation range, arroyo bank/channel separation, generated normals, upward triangle winding and complete mesh topology. This is a geometry pass; no claim is made that the renderer has visually confirmed the new terrain yet. The existing CI already runs this regression, so the next push will validate it through the full Godot workflow and Windows export.

AAA remains not achieved. Continue with the terrain material response, then native desert ground-cover variety.


### Terrain regression correction

The first terrain CI run (#105) confirmed import/parser success and all preceding regressions, but the new test's average generated-normal Y threshold failed. The test was relying on the engine's averaged vertex-normal representation as a proxy for triangle winding. Replaced that assumption with a direct geometric cross-product check on every emitted triangle, while retaining a non-zero generated-normal check. This tests the actual mesh winding independently of interpolation/normal averaging. The terrain change itself remains unchanged; rerun the full validation before proceeding.


## 2026-11-18 development pass 2 — layered Arizona soil response

The #122 and #124 baseline captures show a very dark, nearly uniform brown foreground. The first terrain-height pass adds measurable basin relief and a deeper arroyo, but the current shader still suppresses those forms visually. Replaced the single dark soil blend with a restrained sun-bleached dust/ochre/pale-sand palette, broad sediment variation, clay streaks, arroyo wash staining, slope-aware exposed sandstone, gravel/pores, fine-grain derivative normals, roughness variation and subtle AO. The shader derives slope from the world-space terrain normal, so exposed rock response follows the actual generated surface rather than a screen-space guess.

Added `tests/test_terrain_material.gd` and wired it into the full Godot validation workflow. The regression verifies the material channels and palette ordering; shader compilation is exercised by Godot import and the next rendered Windows preview. No claim of visual success is made until that capture is inspected.


## 2026-11-18 development pass 3 — native creosote ground cover

The inspected #123 capture confirms the raised terrain mesh is still visually subtle at the current preview camera height; the new material pass is therefore being checked separately before any further amplitude change. The same capture also shows a species gap: the open basin contains saguaros, isolated grass tufts and boulders, but no low woody desert shrubs, leaving large areas visually empty.

Added an original procedural creosote-bush mesh with tapered woody stems and paired narrow leaves, vertex-color variation and generated normals. Added three deterministic shape variants and 90 instances in three MultiMesh batches. Placement samples the shared terrain height and explicitly avoids the settlement radius, herd members, tyrannosaur vista and arroyo channel; shrubs are non-colliding ground cover so they do not interfere with player or dinosaur movement.

Added `tests/test_creosote_bushes.gd` and wired it into Godot validation. The regression checks complete mesh arrays, proportions, deterministic geometry and scatter, three draw batches, terrain-aligned roots and clearances. The next Windows capture must be inspected for silhouette quality and overdraw before increasing shrub density or adding more plant species.


## 2026-11-18 development pass 4 — terrain lighting and capture reliability

The new #125 rendered capture was inspected. The foreground remains unusually dark even after the layered soil palette was added. The earlier terrain regression had been corrected to test geometric triangle orientation but had not asserted the generated vertex-normal direction itself. The capture and shader's slope mask together indicate that the terrain normals need to be checked as a lighting input, not only as a triangle count. Reversed the terrain triangle winding to match Godot's front-face convention and strengthened the regression to require upward generated normals on every vertex.

The #125 Windows preview also reached the final `return_overlook` but the 48-second recording ended before `town_return` completed. Increased the deterministic CI capture to 60 seconds and moved its end-frame comparison to 56 seconds, preserving the complete route rather than silently omitting its last waypoint.

The first creosote regression (#108) reached the placement-height assertion and failed; expanded its diagnostic to report the exact instance, actual origin, expected terrain height and error, and made failure cleanup release both temporary test worlds. The next CI run must resolve this before the vegetation pass is considered verified. AAA remains not achieved.


### Creosote placement regression correction

The first placement assertion exposed that reading `MultiMesh.get_instance_transform()` from an off-tree `SceneTree` dummy-renderer test returns the default identity transform rather than the authored CPU-side placement record. The production placement loop already computes the root position before submitting it to the MultiMesh. It now retains those 30 source positions as lightweight node metadata; the regression compares deterministic source placements, verifies each root against the shared terrain-height function, and checks settlement/arroyo clearance without depending on a renderer-side RID buffer. The real Windows preview remains the visual check for the instanced output.


## 2026-11-18 development pass 5 — volumetric creosote foliage

Inspected the successful 60-second #127 capture at native resolution. The terrain normals now point upward (minimum generated normal Y 0.995), and the layered soil shader produces a much more legible sunlit orange-ochre surface with visible sediment breakup. The 60-second capture completes the full preview route and all required waypoints. The first creosote iteration, however, reads as a sparse, dark, spiky tuft rather than a rounded woody Sonoran shrub.

Reworked each leaf from a flat diamond into a small four-ring, five-sided volumetric lens, increased the branch count to 10–12, added a third paired-leaf tier, brightened the sage/olive palette and twig material, raised shrub scale modestly, and increased the instanced population from 90 to 126 while retaining three MultiMesh batches. The regression now requires dense geometry and the 126 seeded, terrain-aligned placement records. This is a mesh/material refinement; the next preview must be inspected before claiming that the shrub silhouette is resolved.

## 2026-11-18 development pass 6 — creosote canopy performance budget

Inspected main `475bdfd1`, the latest commits, both workflows, open issues/PRs, and the failed Windows Build `#129` diagnostics. The #129 preview captured the saloon approach and triceratops close-up but stopped at herd clearance and never completed the south detour; its required waypoint check failed, so no Windows executable was uploaded. The runtime log showed Mesa llvmpipe/OpenGL 3. The capture does not isolate a single bottleneck, but the preceding change had increased every shrub to a dense multi-ring leaf mesh.

Reduced only the creosote-specific geometry cost while preserving the 126 seeded shrubs and their terrain placement:
- Leaf lenses now use three rings and four sides instead of four rings and five sides.
- Creosote woody branches use eight radial sides; saguaros retain their original 16-sided tube geometry.
- Each variant uses 8–10 radial branches, two paired leaf tiers and a terminal leaf, keeping a rounded volumetric canopy instead of reverting to flat cards.
- The regression enforces 3,000–4,000 vertices per variant and a combined source-vertex budget below 470,000.

Godot validation **#112** passed import/parser checks, all existing regressions, the new creosote geometry/scatter budget, headless main-scene launch and Windows x86_64 export. The regression reported **435,456 instanced source vertices across 126 shrubs**. This is a measured geometry budget, not a measured GPU frame-time improvement; the post-merge Windows capture is still required to confirm that the incomplete #129 route is resolved.

## 2026-11-18 development pass 7 — separate visual and collision terrain grids

Kept the 256-segment terrain mesh for visible silhouettes, material response and generated lighting normals, but changed the static collision shape to a 192-segment mesh sampled from the exact same `_terrain_height` function. The collision-only mesh omits normals, which the physics shape does not use.

Extended `tests/test_terrain_relief.gd` to build both production grids, check their vertex counts and confirm that the collision mesh omits its unused normal array. It samples 441 world-space points against the triangle-interpolated collision mesh.

Godot validation **#114** passed. The collision grid uses **43.75% fewer vertices** than the render grid, and the maximum sampled deviation from the authored terrain height was **0.061 m** (limit 0.08 m). The visible 256-segment terrain is unchanged.

## 2026-11-18 development pass 8 — walk-through saloon interior and route evidence

Inspected the existing six building archetypes and their interior builders. The rooms already had walkable floor colliders and archetype-specific furniture, but lacked a coherent exposed timber structure and the preview route never entered one. Added three ceiling joists, four corner studs, five lower wall-trim runs and a named warm lantern to each room. The saloon now has a framed reflective mirror, back shelf and five bottle props behind the service bar.

Added a deterministic preview sequence through the centered saloon doorway: approach, interior bar/mirror framing, exit, then a street-clearance stop before the northbound route. Added `tests/test_building_interiors.gd` for all six room archetypes and expanded the route regression plus Windows capture waypoint list.

The first route regression correctly caught a new path from the saloon exit that crossed the sheriff-office footprint. Added `town_street_clearance` on the open main street and required it in both the route test and Windows capture trace. Final Godot validation **#121** passed:
- Six room archetypes: 18 ceiling joists, 24 corner studs, 30 trim pieces and six lantern lights.
- Saloon bar, mirror, back shelf and five bottle props.
- 15 unique camera stops and 47 seconds of authored route travel, including the saloon interior.
- Existing dinosaur, terrain, rock, roof, vegetation and material regressions.
- Headless main-scene launch and Windows x86_64 export.

The interior route and new vegetation have not yet been visually inspected in a successful post-change Windows gameplay capture. The CI host remains Mesa llvmpipe/OpenGL 3; target-GPU performance, high-quality Forward+ lighting, and independent whole-game visual review remain open blockers.

AAA status remains **not achieved**. Next: merge only after the final PR validation, inspect the post-merge Windows preview and its saloon interior frame, then continue with rock/plant material integration and target-GPU measurement.


## 2026-11-18 development passes 9–12 — saloon prop quality and pre-merge capture

Continued from the measured #130 failure and the open preview-route PR rather than repeating the completed terrain, vegetation, and interior-shell work.

1. Rebuilt the shared interior lantern as a recognizable iron-cage fixture: ceiling stem, upper/lower caps, four protective bars, and a warm emissive globe. The existing warm OmniLight remains the actual illumination source. The interior regression checks fixture components and emissive material.
2. Replaced the five saloon shelf cylinders with one continuous lathed-style bottle mesh per prop, including a tapered shoulder/neck, separate cork and front-facing paper label. Five restrained glass colors distinguish the bottles without introducing unrelated clutter. The regression checks count, mesh surface, bounds, corks, and labels.
3. Added a brass customer-side foot rail with three support brackets and a narrow brass counter inlay. The regression checks the rail mesh length/orientation, supports, and inlay.
4. Enabled the Windows Build workflow on pull requests, not only pushes to main. The pre-merge workflow now requires all 15 named route stops, a route-complete marker, and an elapsed-time value no greater than 50 seconds. This lets the full software-rendered capture and Windows export reject a partial route before merge.

The three saloon passes and the pre-merge CI wiring are committed on the existing PR branch. Their full Godot regression, 60-second capture, route-completion timing, and Windows export remain pending CI at this point. No new visual-quality claim is made until the resulting video is inspected. Mesa llvmpipe/OpenGL 3 remains a known limitation for lighting and target-GPU performance. AAA is not achieved.


## 2026-11-18 development passes 13–14 — saloon light balance and route-complete capture

Inspected the actual PR #131 frames and diagnostics rather than treating the uploaded file as a successful preview. The close saloon frame confirms the lantern fixture and shaped bottle props are present, but the back shelf remains too dark under the runner's OpenGL Compatibility fallback. Added a dedicated shadowless warm OmniLight at the saloon back bar only; its energy, range and shadow policy are covered by the interior regression. This avoids adding a second shadow-casting light to every building.

The #131 Windows capture then provided a precise timing failure: the first 14 of 15 waypoints completed, but town_return was still missing at the 60-second capture boundary. The trace reached return_overlook at 60.18 seconds. The 50-second completion budget was therefore contradicted by measured evidence, not a scene-script error. Replaced the fixed 60-second recording with a recorder that polls for PREVIEW_ROUTE_COMPLETE, stops two seconds after the marker, and times out at 90 seconds. The route marker's accepted elapsed limit is now 85 seconds; video duration and start/end frame movement are still checked, and all 15 named stops remain mandatory.

Godot validation #128 passed all regressions and Windows x86_64 export before this lighting addition. The new lighting regression and dynamic Windows capture are pending a fresh CI run. The #131 60-second preview is a real partial recording, not a complete gameplay artifact; no Windows executable was exported from that run. AAA remains not achieved.

## 2026-11-19 development session — saguaro surface, sandstone micro-relief, and aerial perspective

Started from the inspected main head 6bea57084cc538136e91e284a1bd8ac57c3f96b3. Reviewed the latest commits, open issues/PRs (none), Godot validation #131, Windows Build #134, and the #134 artifacts. Build #134 passed and produced a 34.57-second 1280×720 H.264 preview containing all 15 named route stops plus Windows x86_64 artifacts. The preview was decoded and inspected at the town, saloon, herd, and tyrannosaur stops. It confirms the saloon interior and route work, but the overall scene remains visibly stylized/low-poly; this is not AAA evidence. The renderer fell back from Vulkan to Mesa llvmpipe/OpenGL Compatibility, so SSAO, SDFGI and SSIL were unavailable.

Three substantive passes were completed on branch automation/2026-11-19-saguaro-rock-atmosphere:

1. **Saguaro surface detail.** Added continuous tube UVs to the trunk and arm meshes and replaced the flat vertex-color-only surface with a procedural shader for six longitudinal rib highlights, areole rows, subtle spine flecks and roughness variation. Added tests/test_saguaro_detail.gd to check all three variants, bounded mesh size, finite normals, 0–1 UVs and shader features.
2. **Sandstone material response.** Extended the shared near/distant rock shader with finer grain, sediment banding, fracture/weathering variation, derivative-based micro-relief normals and roughness/AO response. Extended tests/test_rock_lod.gd to check vertex colors/normals and identical multi-scale material code on both LODs. A source review caught a duplicate local declaration in the new assertion block; it was removed before opening the PR.
3. **Arizona aerial perspective.** Enabled restrained warm distance fog at density 0.0011 while keeping volumetric fog disabled for compatibility and cost reasons. Added tests/test_atmosphere_depth.gd to verify the haze range, warm tint, compatibility-safe fog mode and long-range directional shadows.

The Godot validation workflow now runs the new saguaro and atmosphere regressions in addition to the expanded sandstone checks. CI and the PR-triggered Windows capture/export are pending; no new shader/render claim is considered visually verified until the resulting artifact is inspected.

**Next:** inspect the new capture for saguaro ribs/spines, rock strata/micro-relief and horizon haze; correct any shader compile/runtime issues; then continue the whole-world art pass (particularly more natural rock formations, non-cactus vegetation, settlement/interior material variation and animal silhouettes). Target-GPU frame-time/memory measurements and independent whole-game review remain blockers. AAA status: **not achieved**.

## 2026-11-19 visual correction — haze strength and shader cost

Inspected the complete PR #6 Windows preview and its diagnostic bundle before merging. All 15 waypoints completed and the 1280×720 H.264 file is 70.63 seconds; the route marker measured 69.52 seconds versus 33.33 seconds on the previous #134 capture. The new warm fog also washed the whole distant skyline toward beige and reduced separation between mesas and sky. The software renderer was again Mesa llvmpipe/OpenGL Compatibility.

Corrected the two issues using that evidence:
- Reduced aerial fog density from 0.0011 to 0.00035 and lowered sun scatter, retaining a warm but much more restrained horizon tint.
- Reduced the sandstone shader from six 3D noise evaluations per fragment to four. The high-frequency field is now shared by color and derivative-based micro-normal detail; the fracture mask reuses the existing grain/pores fields. The rock regression now enforces this reuse so future detail additions do not silently double the fragment-noise budget.

This is a corrective iteration, not a visual-quality sign-off. A fresh full Godot validation, Windows capture, and frame-time/route-time comparison are pending. Target-GPU performance remains unmeasured; AAA remains not achieved.

## 2026-11-19 visual review — corrected horizon and tighter preview budget

Inspected the corrected #136 capture after reducing fog density and rock shader noise. The complete 15-stop route now measures **37.45 seconds**, down from 69.52 seconds on #135 and close to the previous 33.33-second baseline on #134. This is a CI route-time comparison on the same Mesa llvmpipe/OpenGL Compatibility runner, not a target-GPU FPS benchmark. The 1280×720 video confirms the scene and route still launch, but the sky remains too uniformly beige because the engine applies fog to the sky as well as distant geometry.

The next correction sets Environment.fog_sky_affect to 0.0 so the authored blue-to-ochre procedural sky remains intact while aerial haze still affects distant world geometry. The atmosphere regression now checks that setting. The saguaro close frame showed the new areole/spine flecks but the ribs were too subtle at normal video scale, so the tube rib amplitude and shader contrast were increased modestly. The Windows preview workflow route-time guard is tightened from 85 to 60 seconds; the 37.45-second run leaves useful runner headroom while catching another major shader-cost regression.

The sky-affect and stronger saguaro pass require fresh CI and a new inspected capture. AAA remains not achieved; target-GPU performance and independent full-game review remain blockers.

## 2026-11-19 preview review — sky gradient restored; timing guard recalibrated

Inspected the full #137 capture produced after setting fog_sky_affect to 0.0 and strengthening the saguaro ribs. The sky now retains a blue upper gradient and warm ochre horizon instead of being uniformly beige. The saguaro's longitudinal ribs and pale areole/spine flecks are more legible in the close pass, although the cactus remains a stylized procedural model rather than a photoreal asset. The saloon, herd and tyrannosaur route sections remain present.

All 15 waypoints completed and the route marker reached **66.21 seconds**; the 1280×720 H.264 file is 65.53 seconds. The Windows workflow failed only because the newly tightened 60-second hard budget was exceeded; it did not fail due to a missing waypoint, shader compile error or scene crash. This run confirms that llvmpipe runner timing varies substantially (37.45 seconds on #136 versus 66.21 on #137), so 60 seconds is not a reliable hard gate. The workflow now emits a warning above 60 seconds and retains the established 85-second hard timeout. This route-time metric is not a target-GPU frame-rate measurement.

Godot validation and Windows export passed on the same source revision; the Windows capture artifact is available despite the advisory-budget failure. A fresh Windows workflow is required after this guard correction. AAA remains not achieved.

## 2026-11-19 follow-up — outcrop silhouettes, desert stones and wind-reactive ground cover

Started from main e23082c5223e82aeefdfa822e6df7b668040d20 after reviewing the #140 Windows build, the #137 validation/export run, open issues/PRs (none), the prior preview diagnostics and the full 15-stop #140 H.264 capture. The inspected 1280×720 frames confirm the town and route work, but the world remains visibly stylized: distant rock formations are too regular, small ground stones read as smooth flattened spheres, and grass tufts are sparse flat triangles. The renderer is Mesa llvmpipe/OpenGL Compatibility; target-GPU quality and performance remain unverified.

Three substantive passes were completed on automation/2026-11-19-desert-ground-pass:

1. **Sandstone outcrops.** Increased the near formation ring from 12 to 16 sides, introduced coherent broad ridges, broken edge variation and restrained ledge height changes, and changed the distant LOD to sample eight sides from the same profile. The collision remains generated from the detailed near mesh. Added tests/test_rock_formation.gd to check exact near/LOD geometry budgets, deterministic vertices, normals, strata, collision type and LOD overlap.
2. **Desert stones.** Replaced the smooth SphereMesh pebbles with two deterministic, flattened icosphere-derived sediment variants. Each mesh uses 80 flat-shaded triangles, weathered radial variation and warm vertex-color strata. The two 170-instance batches remain instanced and terrain-aligned. Added tests/test_desert_pebbles.gd for geometry, material response, determinism, placement and batching.
3. **Grass tufts.** Replaced five flat triangular blades with seven curved, tapered, folded blades carrying dry-tip color variation. Added deterministic per-instance wind phases through MultiMesh custom data and restrained two-axis shader sway. The 520 tufts remain in one instanced batch with shadows disabled. Added tests/test_desert_tufts.gd for mesh bounds, normals, shader inputs, per-instance wind data, deterministic placement and retained pebble batches.

The Godot validation workflow now includes all three new regressions. Source-level review corrected the outcrop collision-type assertion and changed the wind-phase comparison to explicit color-channel comparisons. The first pebble and grass placement tests also exposed that MultiMesh instance transforms are not queryable in these unattached headless test roots; the scatter builders now retain deterministic placement records, and the regressions validate those records rather than reporting false zero transforms.

PR #7 was merged into main as ad1ddbaa199fe96234ecd17cf74713c094bce7f7. Godot validation/export run #144 passed the complete regression suite, main-scene headless launch and Windows x86_64 export. Windows Build #147 passed the complete 15-stop route and produced a 1280×720, 30 FPS H.264 preview of 63.60 seconds; the route completion marker measured 62.07 seconds.

The #147 frames were inspected. The seven-blade ground tufts and faceted pebbles are present, but the vegetation still reads as sparse stylized clusters at normal gameplay distance, and the sandstone outcrop improvements are not yet sufficiently showcased by the route. The saloon approach frame is too tight against the facade/doorway and should be reframed to show the full entrance before entering. The town buildings, cactus silhouettes and dinosaurs remain visibly stylized rather than photorealistic.

The capture renderer is Mesa llvmpipe/OpenGL Compatibility. Vulkan initialization failed because VK_KHR_surface was unavailable; SSAO, SDFGI and SSIL were consequently disabled. This is a real route capture and a successful Windows export, not target-GPU quality or performance evidence. Target-device frame-time/memory measurements and independent whole-game assessment remain blockers. Next: correct the saloon approach composition, then continue improving frontier architecture/materials and dinosaur close-up presentation. AAA remains **not achieved**.


## 2026-11-19 follow-up — saloon entrance, weathered timber, and interior wall courses

Started from main `875a86a395106c0869812a911b7cf754b1b3e947`. Reviewed the latest commits, the #149 Windows build and its artifacts, current CI, and open issues/PRs (no pre-existing open issues or PRs). Inspected the complete 64.63-second #149 H.264 preview at 1280×720/30 FPS. The saloon doorway view was obstructed by the outward-swinging door leaf, and the approach camera was too close to the porch. The world remains visibly stylized and is not close to a verified AAA result.

Three substantive passes were completed on `automation/2026-11-19-saloon-architecture`:

1. **Saloon entrance and route composition.** The front door now swings inward and parks parallel to the left jamb. Replaced the single slab with five individually weathered planks, two cross rails, a diagonal brace, iron hinges and a latch. Moved the saloon approach stop beyond the porch and aimed it at the doorway so the exterior facade is framed before the camera enters. Extended the route and building regressions to check the door construction and entrance framing. Windows Build #150 passed; its 51.60-second 1280×720/30 FPS preview was inspected at the saloon approach and interior stops. The open doorway no longer blocks the view of the back bar, and the approach now shows the saloon facade. This is a route-composition correction, not a photorealism claim.

2. **Frontier timber material.** Extended the shared weathered-wood shader with fine directional fiber lines, narrow checks/cracks derived from the existing pore field, knot darkening, sun bleaching, and more varied roughness/AO. Wall boards and roof shingles retain different grain scales while sharing the same material response. Added `tests/test_frontier_wood_material.gd` and wired it into Godot validation; the new regression passed in the full validation run.

3. **Interior timber courses.** Added seven rear-wall and fourteen side-wall plank courses per building as a single 21-instance MultiMesh batch, reusing one unit box mesh and the weathered wood shader. Added deterministic placement/scale metadata and expanded the six-building interior regression to check board counts, dimensions, wall alignment, and material use. The first test attempt exposed the known limitation that MultiMesh instance transforms read as identity in unattached headless test roots; the builder now records deterministic source transforms and the test validates those records. A subsequent typed-index parse error was corrected before the passing run.

Godot validation/export run **#153** passed the complete regression suite, main-scene headless launch, and Windows x86_64 export. Windows Build **#156** passed the complete preview route, recording, Windows export and artifact uploads. Its H.264 preview is 40.57 seconds at 1280×720/30 FPS; the runtime diagnostics record all 15 named stops and `PREVIEW_ROUTE_COMPLETE: elapsed=39.1` seconds. The video frames were inspected at the saloon interior, exterior, herd and tyrannosaur stops.

The preview renderer again failed to initialize Vulkan because `VK_KHR_surface` was unavailable and fell back to Mesa llvmpipe/OpenGL 3 Compatibility. SSAO, SDFGI and SSIL were therefore unavailable. The preview is a genuine CI software-rendered capture, not target-GPU visual or performance evidence. No target PC/graphics card has been specified or benchmarked, and no independent whole-game art review has been completed. AAA remains **not achieved**.

PR #8 (`Improve saloon entrance framing and door construction`) contains the three passes and their regressions; it is ready for merge after the final head/status check. Next: continue the exterior architecture pass across the other town buildings (side elevations, porch/roof transitions, shutters and material variation), then revisit dinosaur close-up presentation and vegetation density. Do not repeat the saloon door or interior board work.

## 2026-11-20 follow-up — exposed side framing, window shutters, and physical trade signboards

Started from main `b58527fb07b5602b3c8428df9218bb9edf1d151a` after reviewing the latest commits, the #158 Windows preview, current CI, and open issues/PRs (no pre-existing open issues or PRs). Inspected the 53.10-second 1280×720/30 FPS #158 capture. The saloon oblique view showed a nearly featureless dark side elevation; all six buildings shared floating trade lettering and plain front windows. The world remains stylized, and AAA is not achieved.

Three substantive passes were completed on `automation/2026-11-20-frontier-facades`:

1. **Side elevation construction.** Removed the full-height dark trim overlay that masked the siding. Replaced it with three exposed structural posts per side, upper/lower belt rails, continuous side eaves fascia, and five exposed rafter tails per side. The geometry is applied consistently to all six town archetypes.
2. **Front window joinery.** Added paired weathered timber shutter panels around both street-facing windows, four horizontal slats per shutter, and two iron hinge straps per shutter. Panels, slats, and hinges are each batched in a MultiMesh to keep the additional facade detail to three draw batches per building. Deterministic source positions are retained for headless regression checks.
3. **Trade signboards.** Replaced floating Label3D lettering with a physical timber backing, top/bottom/side rails, paired iron hangers and braces, and four visible corner fasteners. Trade text is positioned on the signboard for all six buildings.

Added `tests/test_frontier_exterior.gd` and wired it into `.github/workflows/godot-validation.yml`. The first CI attempt caught a GDScript type-inference error for `shutter_x` (loop values were Variants); it was corrected with explicit float conversion in `dedff22b1c774b74837aac2da921ec8087ee4285`.

Godot validation/export run **#157** passed all 32 workflow steps: script import, all 26 regression scripts (including the new six-building exterior regression), main-scene headless launch, Windows x86_64 export, and build artifact upload. The exterior regression passed for all six buildings, including side framing counts, shutter batch counts/positions, and signboard construction.

PR #9 was merged into main as **c54e6c3c7fee1557943d1310da4b3cb37c65d69c**. The separate Windows Build #160 passed script validation and was still running its software-rendered gameplay capture at the time this entry was written; no new video has been visually approved yet. The prior #158 preview remains a genuine Mesa llvmpipe/OpenGL Compatibility capture, not target-GPU evidence. Target-device frame-time/memory measurements, a modern-GPU render review, and independent whole-game art assessment remain blockers. Next: inspect the #160 facade close-up, correct any shutter/signboard overlap revealed by the render, then continue with business-specific building silhouettes and roof/porch transitions. AAA remains **not achieved**.

## 2026-11-20 performance follow-up — batch repeated facade geometry

The first exterior-detail preview (#160) was inspected rather than accepted on CI status alone. It showed the shutters, framed trade board and side structure, but the route elapsed time was **72.4 s** versus **51.88 s** on the pre-detail #158 baseline, using the same Mesa 26.0.8 llvmpipe/OpenGL Compatibility renderer. This ~39.6% slowdown was treated as a real regression requiring a follow-up.

PR #10 added a shared `_add_scaled_mesh_multimesh` helper and converted the repeated facade elements to deterministic instance batches:
- Side posts, belt rails and eaves fascia: 12 individual meshes → 1 MultiMesh batch per building.
- Side rafter tails: 10 individual meshes → 1 MultiMesh batch per building.
- Signboard rails, iron hangers/braces, and corner bolts: 12 individual meshes → 3 MultiMesh batches per building.
- Shutter panels/slats/hinges remain in their three existing batches.

This removes **29 repeated mesh nodes per building (174 across six buildings)** while retaining the source positions/scales/rotations in metadata for regression tests. The expanded exterior test checks all six building archetypes, instance counts, dimensions, and brace angles.

PR #10 was merged into main as **d15732598f3ffadde737ad5ec528f27e14032dbc**. Godot validation/export **#160** passed all 32 steps, including import, 26 regression scripts, the new exterior batching test, main-scene launch and Windows x86_64 export. Windows Build **#163** also completed successfully and produced a real 1280×720/30 FPS preview (52.60 s video) plus diagnostics.

I inspected the #163 capture and its route log. The same software-rendered route measured **51.99 s**, compared with 51.88 s baseline: +0.11 s (+0.2%), effectively recovering the prior timing while retaining the facade details. The saloon and general-store shutters, side framing and framed trade signs are visible. The close saloon approach still crops the upper signboard edge; this is a known camera-framing defect, not a model-generation failure.

The renderer still reports missing `VK_KHR_surface`, falls back to OpenGL Compatibility on Mesa llvmpipe, and disables SSAO/SDFGI/SSIL. The timing comparison is useful only as a same-runner software-renderer regression check; it is not a target-GPU benchmark. No independent whole-game art review, high-end hardware performance test, complete interior/weather route review, or AAA sign-off has been completed. Next: widen/back off the saloon approach camera to keep the full signboard in frame, then continue building-specific silhouettes and roof/porch joinery. AAA remains **not achieved**.

## 2026-11-20 camera-framing follow-up — saloon storefront

The #163 facade preview showed that the close saloon approach cropped the top edge of the new signboard. PR #11 moved the saloon approach/exit camera from z=-2.7 m to z=0.5 m, kept it centered on the open doorway, and re-aimed the exit toward the street. The route regression now requires the 8 m+ full-facade framing distance while preserving all 15 stops, the centered doorway transitions, building clearance, and the 24.0-second authored travel budget.

PR #11 was merged into main as **b245222c84988bae33cd308b828dfa92e3e1b109**. Godot validation/export **#163** passed all 32 workflow steps, including the updated preview-route test, main-scene launch and Windows x86_64 export. Windows Build **#166** completed successfully and produced a real 1280×720/30 FPS capture (72.63 s video) plus diagnostics. I inspected the saloon approach frame: the full trade signboard, both shutters, and the porch now fit in frame.

The #166 software-rendered route measured **71.69 s**, above the 60 s advisory threshold but below the 85 s hard CI budget. This is slower than the #163 batched-facade measurement of 51.99 s. The difference is observed, but a single llvmpipe run cannot isolate whether the wider storefront view, runner load, or another variable caused it. Keep this as a performance follow-up; do not present it as a target-GPU benchmark. Renderer diagnostics remain unchanged: Vulkan surface is unavailable, OpenGL Compatibility uses Mesa llvmpipe, and SSAO/SDFGI/SSIL are disabled.

Next: profile the town facade visibility/LOD and repeat the preview timing under controlled conditions; retain the wider saloon framing unless a less expensive camera composition can preserve the full signboard. Continue the business-specific silhouettes, roof/porch joinery, interiors, weather, and target-GPU measurements. AAA remains **not achieved**.


## 2026-11-21 follow-up — shared timber shader, shared shingle material, and batched side courses

Started from main `de4d5da497ed9c333545e34fd2760977e1bfaf7d` after reviewing the latest commit, CI run #165, Windows workflow history, and open issues/PRs (none). The previous facade work still constructed the same weathered-wood shader source repeatedly for each wood material, allocated identical roof-shingle materials per building, and represented the 14 horizontal side courses as separate mesh nodes on each building.

Three implementation passes on `automation/2026-11-21-wood-material-and-siding-batches`:

1. Cache a single weathered-wood `Shader` per world and reuse it across tinted/scale-varied `ShaderMaterial` instances. Tint and grain-scale remain material uniforms, so material variation is preserved while duplicate shader resources are removed.
2. Lazily create and reuse one vertex-color roof-shingle `StandardMaterial3D` across the six buildings; preserve the authored vertex colors and roughness.
3. Replace 14 separate side-course boxes per building with one 14-instance `MultiMesh` batch. Preserve source positions/scales in metadata and extend the exterior regression to assert the batch budget and dimensions across all six building archetypes.

The exterior regression additionally verifies that every building shares the exact wood shader and shingle material resource. This is a source/resource optimization, not a claim of measured GPU frame-rate improvement. Fresh Godot validation, Windows export, and a visually inspected render are required before the change is treated as verified. The current runner's Vulkan surface limitation and lack of target-device benchmarking remain blockers. AAA remains **not achieved**.


## 2026-11-22 follow-up — distinct stable, sheriff, and general-store architecture

Started from the post-merge main commit `55193aee4d44dcf3a5f943616b7eb14613f68218`. Reviewed PR #12 and both final workflows: Godot validation #168 passed all 26 existing regression scripts, main-scene launch, and Windows x86_64 export; Windows Build #171 succeeded and produced a 71.63-second 1280×720/30 FPS preview. The preview was extracted and inspected at the storefront, saloon interior, and town overview. It confirms that the six buildings still share a nearly identical single-story shell, and that the general store lacks weather protection while the stable and sheriff office read like ordinary shops. The render remains Mesa llvmpipe/OpenGL Compatibility, not target-GPU evidence.

Three architectural passes were implemented on `automation/2026-11-22-distinct-frontier-archetypes`:

1. **Stables:** Added a track-mounted pair of sliding timber door leaves with diagonal braces and iron rollers, plus a framed hayloft vent with five vertical slats and two horizontal rails. The original walkable shell and interior collision remain unchanged.
2. **Sheriff office:** Added an eight-instance iron grille batch (six vertical bars and two crossbars) positioned behind the shutters, and a separate ten-point brass star badge with a center stud. The badge radius was adjusted after a bounds review so the regression can distinguish the star silhouette from a circle.
3. **General store:** Added an eight-stripe, two-sided canvas awning with a short valance, two sloped timber support arms, and a front rail. A source review caught a potential seam between adjacent stripes; the drop is now evaluated at shared stripe boundaries so the panels meet continuously.

Added `tests/test_building_archetypes.gd` and wired it into `.github/workflows/godot-validation.yml`. The test checks stable door/vent batches, sheriff grille counts and metallic star geometry, general-store awning vertex colors/material/bounds, and prevents archetype details from leaking onto unrelated buildings.

Source-level checks after each pass confirmed the dispatcher, stable geometry, sheriff grille/badge construction, and continuous awning boundary calculations. Godot is not installed in the local container, so runtime parsing and the new regression await GitHub Actions. The final PR must pass the complete Godot suite and Windows x86_64 export before merge. No new visual capture has yet been produced for these changes. Next: inspect the new three-archetype render, then give the hotel and rail office distinct silhouettes and continue target-hardware profiling. AAA remains **not achieved**.


### Visual correction after #173 capture

Windows Build #173 completed successfully and its real 1280×720/30 FPS capture was inspected. The striped general-store awning is visible in the street composition, but the sheriff badge read only as a small bright point beneath the deep gable shadow. This is a visible defect, so the badge was moved slightly forward, given two-sided rendering, a restrained low-energy brass emission, and a brighter worn-gold albedo. The regression now checks culling, emission, and forward placement as well as mesh bounds. The 15-stop route completed in 37.83 seconds on llvmpipe; this is a software-renderer route duration, not an FPS benchmark. Re-run Godot validation, Windows export, and a fresh visual capture before merge.


### Final verification and merge — PR #13

The badge readability correction was validated on the final PR head. Godot validation/export **#173** passed all **33** steps, including the new three-archetype regression, main-scene headless launch, and Windows x86_64 export. Windows Build **#176** passed script validation, completed the unchanged 15-stop preview route, exported the Windows executable, and uploaded the build, preview, and diagnostics.

The real preview is **1280×720 at 30 FPS**, 53.6 seconds long; the route completion marker reported 52.33 seconds on Mesa llvmpipe. The capture was inspected: the sheriff star is now clearly visible above the storefront sign, and the general-store awning reads in the street view. The fixed route does not isolate the stable sliding doors and hayloft vent, so those are source- and regression-verified but still need a dedicated close-up visual review.

PR #13 was squash-merged into main as **2656fb0b1f5058e33090466bbb32605a4b9279e6**. Next: add a separate stable close-up inspection route without changing the baseline 15-stop control route; continue distinct hotel and rail-office silhouettes, then profile target-GPU performance. Renderer limitations remain: the CI host lacks `VK_KHR_surface`, falls back to OpenGL Compatibility on Mesa llvmpipe, and disables SSAO/SDFGI/SSIL. No target-device benchmark or independent whole-game art review exists. AAA remains **not achieved**.


## 2026-11-23 — indexed terrain lattice and cached height samples

Started from verified main `e6b464a89140de1098454028dcb4c441ecfa9229`. Reviewed the latest main commit, successful Godot validation/export #175, successful Windows Build #178, the latest development log, and open issues/PRs (none). Continued the unfinished terrain/LOD performance work rather than repeating storefront or dinosaur changes.

Three focused passes:

1. **Terrain generation:** replaced the expanded triangle stream with a shared indexed grid. Each lattice point is added once and adjacent cells reference the shared corners using the prior triangle winding. This reduces the 256-segment visual grid from 393,216 repeated vertex submissions to 66,049 unique grid vertices while retaining 393,216 triangle indices.
2. **Height evaluation:** precompute each grid height once into a packed float array before building triangles. Previously each corner height was re-evaluated in adjacent cells, up to six times per lattice point. The 192-segment collision grid similarly now samples 37,249 unique lattice positions rather than emitting 221,184 repeated vertex records. Terrain shape still comes from the same authored `_terrain_height` function, so visual/collision profile alignment is preserved.
3. **Regression coverage:** updated `test_terrain_relief.gd` to assert exact shared-grid vertex and index counts, deterministic world-space lattice coordinates, valid indices, generated upward normals, collision mesh omission of normals, and interpolation against the indexed collision triangles at the existing 441 sample points.

This is a topology/submission optimization, not a visual asset claim. The code and regression were committed to a review branch. Godot is unavailable in the local execution container, so no local engine parse or render is claimed; GitHub Actions must validate the indexed SurfaceTool path and Windows export before merge. The previous successful main CI does not validate these new commits. No new video was produced in this pass. Next: inspect the PR validation and Windows build artifacts, fix any engine/API or normal-winding regressions, and merge only after checks pass. Target-GPU profiling and independent whole-game visual review remain unavailable; AAA is **not achieved**.


## 2026-11-25 — shared sandstone material, scale-aware rock LOD and lighter collision

Started from main `6e32bcc6be32abfc718e2a1e765f3015a7be3301` after PR #14 merged. The indexed terrain change passed Godot validation/export #178 and Windows Build #181 on its final PR head. Main's post-merge Godot validation/export #179 also passed; Windows Build #182 was still running when this entry was prepared.

Three focused passes:

1. **Close the terrain iteration:** reviewed the final PR checks and the actual Windows Build #181 gameplay-preview artifact. The capture is 1280×720, 30 FPS and 66.6 seconds; all 15 scripted waypoints completed in 65.62 seconds on Mesa llvmpipe. I inspected a contact sheet spanning the town, saloon, desert, herd and return route. This is a real software-rendered preview, not a target-GPU benchmark. It shows the current deliberately stylized/low-poly state clearly; it is not photorealistic and does not approach the RDR2 visual target. The CI renderer reports missing `VK_KHR_surface`, falls back to OpenGL Compatibility on Mesa llvmpipe, and disables SSAO, SDFGI and SSIL.
2. **Share the sandstone shader resource:** cache one `ShaderMaterial` per world instance instead of constructing an identical shader/material for every rock formation and boulder batch. The regression now creates multiple outcrops in one world and asserts that near/far meshes and separate outcrops reference the same material resource. This avoids redundant material/shader resources; no draw-call or FPS gain is claimed.
3. **Reduce rock physics cost and scale LOD thresholds:** create the eight-sided distant rock mesh once, use it for the distant visual and static concave collision shape, and scale near/far visibility distances and fade margins with each outcrop's scale. The authored near mesh remains 160 triangles; the distant/collision mesh is 48 triangles (70% fewer collision triangles by mesh topology). Regressions cover unit, 0.9× and 1.5× outcrops, material reuse, collision face count, and deterministic geometry. This is a topology budget, not a measured physics-time improvement.

Files changed on the review branch:
- `scripts/world.gd`
- `tests/test_rock_lod.gd`
- `tests/test_rock_formation.gd`
- `DEVELOPMENT_LOG.md`

The two rock regressions are wired into the existing Godot validation workflow. GitHub Actions must validate the final branch head and run the Windows export/preview before this work can be merged. No local Godot runtime is available. The preview route currently shows a recognizable but simple settlement and dinosaur silhouettes; target-hardware rendering, high-quality material close-ups, and independent whole-game art review remain blockers. AAA is **not achieved**.

Next: inspect the final branch CI and artifacts; fix any GDScript/API regressions; merge only after Godot validation and Windows export succeed; then add a dedicated rock/mesa close-up checkpoint and begin measured target-GPU profiling when a target device is available.


## 2026-11-26 follow-up — richer sandstone outcrop rings and surface-aligned micro-relief

Started from the freshly updated main after reviewing the merged rock-material/collision PR #15, its final Godot validation/export #180, Windows Build #183, open PRs/issues, and the previous work log. PR #15 was merged as **52e7d782febbc87a8c2e2c73e25025c89fe92d5d** only after both workflows passed on its exact head. Downloaded and inspected its actual 1280×720, 30 FPS, 66.13-second gameplay capture. The settlement and dinosaurs are visibly stylized/low-poly, with broad simple ground and rock silhouettes; this is genuine software-rendered evidence, not AAA confirmation.

Three follow-on passes on `automation/2026-11-26-rock-strata-detail`:

1. **Near outcrop geometry:** increased the authored sandstone formation from 16 to 24 radial segments and from 5 to 7 height rings. Near mesh budget is now 1,008 vertex records / 336 triangles (previously 480 / 160), adding intermediate ledges and a less faceted silhouette. The shape remains deterministic and uses original procedural geometry, not third-party textures.
2. **Distant/collision mesh:** changed the eight-sided LOD to sample every third point from the 24-sided near mesh and added a fourth vertical ring level. The distant/collision mesh now has 192 vertex records / 64 triangles (previously 144 / 48); it retains more vertical silhouette detail while collision remains about 19.0% of the expanded near mesh triangle budget. LOD indices and strata colors were updated together.
3. **Material and regression:** replaced the previous arbitrary view-axis normal perturbation with derivative-based world-space bump mapping aligned to the geometric surface normal, reusing the existing fine-grain field (no extra noise octave). Regression tests assert exact near/far topology, deterministic vertex data, generated normals/color strata, non-flat seeded color variation, authored height bounds, collision topology ratio, LOD handoff scaling, and the shader's stable derivative-based normal path.

Source-anchor and replacement checks passed after each commit. Godot is not installed in the local container, so engine shader compilation, regression execution, Windows export, and a fresh visual capture are pending GitHub Actions on the PR head. The existing CI preview uses Mesa llvmpipe/OpenGL Compatibility with several high-end lighting features disabled; target GPU/frame-time profiling and independent whole-game art review remain blockers. AAA is **not achieved**.

Next: run the full Godot regression and Windows export workflows; correct any shader compiler or mesh-winding issue revealed by the engine; inspect the new rock close-up in the Windows preview; then continue rock/mesa material close-ups and vegetation/ground-cover density without altering the fixed 15-stop baseline route.


### Visual follow-up — reduce sub-pixel rock bump aliasing

The #187 Windows preview was downloaded and inspected at the rock/mesa waypoint. The expanded silhouette is visible, but the new derivative bump path produced harsh black speckling on nearby rocks. This is a genuine visual regression, so PR #16 was **not merged**. The diagnosis is high-frequency bump input aliasing at screen distances, not a shader compile failure: the Windows preview completed and the Godot regression/export passed.

Changed the bump-height source to reuse the existing lower-frequency `grain` field rather than `fine_grain`, reduced the derivative bump amplitude to 0.035, and added a regression that rejects the high-frequency albedo field as a normal height. This avoids an additional noise evaluation and should retain subtle surface relief while removing unstable speckle. Re-run the same fixed preview route and inspect the same rock waypoint before merge. Target GPU and Forward+ lighting evidence remain unavailable; AAA remains **not achieved**.


### Second visual correction — reduce bump amplitude on faceted boulders

The fixed #189 preview removed the fine-grain shimmer but still showed hard dark facets on close instanced boulders. The renderer is llvmpipe/OpenGL Compatibility, and this normal perturbation is too strong for the low-resolution procedural mesh at close range. Reduced the derivative bump multiplier by another factor of ten (0.035 → 0.0035), retaining the world-space surface-aligned calculation and lower-frequency grain input; the shader regression now locks this conservative amplitude. A third fixed-route capture is required before merge. The faceted geometry and shadowing of existing boulders remain a separate art/lighting task if they persist after this adjustment. AAA remains **not achieved**.


### Final rock normal-artifact correction — retain geometric normals

The #191 fixed-route capture still showed dark triangular facets on close instanced boulders even after reducing derivative bump amplitude to 0.0035. The issue is persistent in the software-rendered preview, so I removed the derivative normal override rather than accept or hide the artifact. The rock shader now retains the generated mesh normal and uses the existing multi-scale procedural albedo/roughness for surface variation; silhouette microdetail is provided by the expanded seeded rings and boulder mesh geometry. Regression tests now require the fine-grain albedo/roughness path and reject the unstable derivative bump code. This is a visual-stability correction; no normal-map or AAA claim is made. Re-run the fixed preview route and inspect the same near-boulder stop. If dark facets remain, investigate the existing mesh/shadow bias separately before merging.


### CI correction — restore the sandstone color response

The first validation after removing the derivative normal block caught an overly broad source replacement: it also removed the intervening sediment/fracture/stone color calculations, leaving `ALBEDO = stone` with an undefined variable. The Godot rock-LOD regression failed immediately, before the rest of the suite. Restored the original bedding, fracture, erosion and albedo expressions; removed the obsolete `micro_relief` token from the regression and retained checks for fine-grain albedo, sediment, fracture, ALBEDO and roughness. Re-run the full Godot validation and preview before merge.


## 2026-11-26 — indexed near and distant sandstone mesh topology

Started from the latest main commit **9ec7066d3ce25a827f384043e3e6124728bd7ff5**, after reviewing merged PR #16, its CI/Windows preview notes, the current open PR/issue lists (none), the rock shader, both rock regression scripts, and the previous log. PR #16's final fixed-route capture was reviewed in the preceding run; it removed the persistent derivative-bump dark facets, but the sandstone remains a stylized procedural asset.

Three sequential implementation passes on `automation/2026-11-26-indexed-rock-mesh`:

1. **Near outcrop:** convert the 24-sided/7-ring wall from a fully expanded 1,008-vertex triangle stream into shared side-ring vertices and indexed triangles. Keep crown/base cap vertices separate from the wall so generated normals smooth the ledges while preserving crisp cap edges. The mesh now stores 218 unique vertices and 1,008 indices (336 triangles), instead of 1,008 duplicated vertex records.
2. **Distant LOD:** index the 8-sided/4-level mesh using shared ring vertices and separate cap vertices. It now stores 50 unique vertices and 192 indices (64 triangles), instead of 192 duplicated vertex records. Static collision still derives from the distant mesh, so its face budget remains 64 triangles (about 19.0% of the near triangle budget).
3. **Regression coverage:** update rock LOD and formation tests to assert exact unique vertex/index budgets, valid index bounds, deterministic index topology, complete triangles, non-degenerate near faces, shared material identity, and collision-to-near triangle ratio. Existing LOD distances and seeded geological strata are unchanged.

Changed files: `scripts/world.gd`, `tests/test_rock_lod.gd`, `tests/test_rock_formation.gd`, and this log. Source-anchor and replacement checks passed after each edit; no local Godot executable is available, so engine validation, collision construction, Windows export, and a fresh fixed-route capture must be completed by PR CI before merge. This is a mesh-memory/topology and normal-sharing change; no target-GPU frame-time improvement is claimed. Continue by checking the full Godot validation and Windows preview on the final branch head, inspect the same near-outcrop waypoint for smoothing or cap shading regressions, and only then merge. AAA remains **not achieved**.


## 2026-11-27 — higher-resolution sandstone and irregular weathering

Reviewed the current `main` (still `9ec7066d3ce25a827f384043e3e6124728bd7ff5`), open PR #17, its final Godot validation #208 and Windows Build #211, and inspected the actual 1280×720 fixed-route captures. The near outcrop is still visibly faceted and its bedding repeats too tightly; the software-rendered images also confirm the broader project remains stylized rather than near the RDR2 target.

Three sequential passes on PR #17:

1. **Near/far geometry:** increased the authored outcrop from 24 sides × 7 rings to 32 sides × 9 rings. Near mesh budget is now 354 unique vertices / 1,728 indices (576 triangles). The eight-sided far mesh samples every fourth near-ring point across five levels and uses 58 vertices / 240 indices (80 triangles). The 80-triangle static collision remains derived from the far mesh; at 13.9% of the near triangle budget it stays below the 20% limit.
2. **Collision and topology regression:** changed the collision budget check to compare triangle counts (rather than mixing face-vertex count with index count) and added an unordered triangle-set comparison between the generated concave collision shape and the far render mesh. Added far-LOD degenerate-triangle checks and explicit cap/center normal indices for the new topology.
3. **Material and normal QA:** reduced the regular sediment frequency from 3.4 to 0.78 world-space cycles per metre, warped bedding with low-frequency breakup, and added a restrained iron-oxide color variation while keeping geometric normals stable (no derivative bump). Regressions now check every side-ring normal points outward and require the irregular-bedding/iron-oxide shader terms.

Changed files: `scripts/world.gd`, `tests/test_rock_lod.gd`, `tests/test_rock_formation.gd`, and this log. Structural/source-anchor checks passed during authoring. Godot is not installed in the authoring container; run the full Godot validation and Windows fixed-route preview on the final PR head before merge. No FPS improvement or AAA claim is made. Continue by checking the new near/far captures for silhouette, cap shading and LOD pop, then validate collision topology and the Windows export. Target-GPU performance and independent whole-game visual review remain open blockers.


### Final corrections and validation — 2026-11-27

The first all-vertex radial-normal regression exposed an actual far-LOD normal inversion: minimum radial dot `-0.9886` at side vertex 5. Replaced the generated-and-flipped path with explicit normals from the vertical and circumferential ring tangents, guarded so each normal points away from the outcrop axis. Added explicit GDScript vector types after the next import pass caught type-inference errors.

The #220 fixed-route capture then exposed daylight beneath the near outcrop where its flat base crossed a dune slope. The base ring now samples the same `_terrain_height()` function at each perimeter point and sits 0.35 m below that terrain. The formation regression verifies all 32 base vertices against the expected terrain offset; collision continues to be generated from the same far LOD.

Final evidence on head `a426349178a50fe7231629b10b200a381e06d34b`:
- Godot validation #219 — passed, including rock LOD/collision, outcrop geometry, all remaining regressions, headless main-scene launch and Windows x86_64 export.
- Windows Build #222 — passed; 1280×720, 30 FPS, 17-stop fixed route, 56.6-second video. The close/far rock stills and video were downloaded and inspected. Base contact is visibly improved and no radial-normal inversion appears in the captured LODs.
- Renderer remains Mesa llvmpipe/OpenGL Compatibility because the CI host lacks the Vulkan surface extension; SSAO, SDFGI and SSIL are unavailable. These captures are not target-GPU performance evidence.

The #222 herd close-up still shows the triceratops tail visibly detached from the pelvis. Next priority is to correct the tail-root placement and add an attachment regression, then continue with animal anatomy and the broader settlement/vegetation art pass. No FPS improvement or AAA claim is made; target-GPU benchmarking and independent whole-game visual review remain open blockers.


## 2026-11-27 — triceratops tail-to-pelvis integration

Started from the current main head 2b544751c94ecbb444b94a1b557df96e5ae0aeab. PR #17 is merged. Inspected its successful Godot validation #219 and Windows Build #222, then downloaded and reviewed the actual preview-herd-close.png from the #222 diagnostics. The old tail root at local Z=2.05 is visibly separated from the pelvis by a gap; the first corrective branch commit moves the root to Z=1.48, inside the rear torso silhouette.

Three sequential implementation passes on automation/2026-11-27-triceratops-tail-attachment:

1. **Tail geometry and resource reuse:** index the shared tapered-tail ring vertices before normal generation so adjacent rings receive smooth shared normals. Make ring/side resolution configurable; triceratops tails now use 12 rings × 20 sides with a 0.39 m base radius. Cache this immutable higher-resolution mesh across herd animals while retaining separate per-animal skin materials. Name the tail pivot for direct regression access.
2. **Anatomical attachment regression:** update tests/test_dinosaur_tail.gd for indexed topology, valid indices and normalized normals. Add tests/test_triceratops_tail.gd, which constructs differently scaled/yawed herd animals, checks that the tail cap plane aligns with an actual rear-body loft ring, tests every cap vertex against that pelvis cross-section, verifies at least 0.18 m of burial behind the body rear bound, and confirms shared geometry with distinct skin materials.
3. **CI integration:** add the new tail attachment test to .github/workflows/godot-validation.yml so it runs with the existing Godot 4.4.1 regression suite before the Windows export.

Source-anchor and file-structure checks passed during authoring. The new Godot test and Windows export have not yet run on this branch; create/update the PR and require the complete validation and fresh fixed-route capture before merge. The previous #222 screenshot is evidence of the original defect, not evidence that the new branch fixes it. No FPS or AAA claim is made. Continue by inspecting the new preview-herd-close.png and only then decide whether the tail root/radius needs further adjustment. Target-GPU benchmarking and independent whole-game visual review remain open blockers.


### Follow-up from the first tail close-up — 2026-11-27

The first PR #18 Windows preview (#225) confirms the root move removes the open air gap: the tail now intersects the pelvis silhouette. Inspection of the actual preview-herd-close.png still shows a hard rear-cap step, so the first attachment fix is not treated as final.

Refined the triceratops tail cross-section: the cached 12×20 mesh now uses a 0.44 m base radius and 0.95 vertical ratio, with its pivot center lowered to Y=1.285. At the body rear plane, the first tail ring is sized to cover the authored pelvis cap instead of leaving a narrow exposed rim. The regression now checks both root-cap burial and the first tail ring's width/height coverage of the actual rear body cap for the two herd scale/yaw variants.

These follow-up geometry and regression changes are on the same PR branch. Godot validation and Windows preview must be rerun on the new head; the #225 image validates only the intermediate state. Do not merge until the new close-up is inspected. No performance or AAA claim.

## 2026-11-28 — fixed-route side view for triceratops tail attachment

Reviewed current main, PR #18, its latest completed Godot validation #225 and Windows Build #228, open issues (none), the PR's changed source/tests, and its actual gameplay-preview artifact. The 73.63-second MP4 is 1280×720 at 30 FPS. I decoded the video and inspected representative frames including the herd close-up (around 52 s). The tail root now intersects the pelvis silhouette, but the existing head-focused front-quarter view does not isolate the rear attachment; the animal remains visibly stylized/low-poly, with strong overlapping joint/shading boundaries. This capture is evidence for the current PR head only, not for the follow-up commits below, and it is not target-GPU performance evidence.

Three sequential passes:

1. **Evidence review:** confirmed the #225 validation and #228 Windows export/preview completed successfully on PR head `b93bc02d`. The artifact includes the executable, preview video and diagnostics. Visually, the current head close-up is not a dedicated side-on pelvis/tail-root inspection.
2. **Control-route improvement:** added an 18th `herd_tail_close` checkpoint aimed at the authored tail pivot (local Z 1.48, pivot Y 1.285), with a 5.5–7.5 m framing band. The head stop was shortened by 0.5 s, the clearance stop by 0.5 s, and the new stop adds 1.0 s, preserving the existing total route travel budget.
3. **Route-safety regression and correction:** extended `tests/test_preview_route.gd` to validate the head-to-tail camera segment, distance from the lead animal and clearance from the other two herd members. The first proposed camera location crossed through the lead animal; the geometric route check exposed this during authoring. Moved the camera back to the same west flank (X=-37) and shifted it 0.5 m along Z, so the shot changes aim to the pelvis without cutting through the animal. The exit-to-clearance check now starts at the tail-root stop and still requires monotonic separation.

Files changed in this follow-up: `scripts/world.gd`, `tests/test_preview_route.gd`, and this log. The world and route-test changes are committed to the existing PR #18 branch in small sequential commits. Source-anchor/replacement checks passed; the new route regression has **not yet run in Godot**, and a fresh Windows preview for the side view has not yet been produced. GitHub Actions should validate the latest branch head; inspect the new tail-root frame before merge.

No third-party assets were added. AAA remains **not achieved**: the capture shows simplified meshes and materials, software rendering (Mesa llvmpipe/OpenGL Compatibility), no target-GPU benchmark, and no independent whole-game art review. Next: verify current branch HEAD and CI, correct any route/test issue, inspect the new tail-root close-up, then continue animal anatomy/material integration and the fixed-scene world-quality matrix.


## 2026-11-29 — triceratops pelvis shading and tail-root overlap

Reviewed current `main` (still `2b544751c94ecbb444b94a1b557df96e5ae0aeab`), PR #18, open issues (none), both PR workflows #229/#232, and the fresh Windows Build #232 gameplay artifact. The Godot validation/export workflow #229 and Windows Build #232 both completed successfully on PR head `1132c32b34913ac787e7baaa2d38326d6a4eaa25`. The 76.63-second, 1280×720, 30 FPS MP4 was downloaded and inspected at the herd close-up (54–55 s). The tail now intersects the pelvis, but a distinct vertical shading/geometry boundary remains at the tail root; this is visible evidence that the earlier cap-containment regression was not sufficient to call the attachment visually finished.

Three sequential corrective passes on the existing PR branch:

1. **Pelvis loft shading:** the triceratops body loft previously emitted duplicated triangle vertices and generated per-face normals. Added `SurfaceTool.index()` before normal generation so the 29×28 loft rings share vertices and produce averaged normals. Updated `tests/test_triceratops_body.gd` to require 814 unique vertices, 4,872 indices (1,624 triangles), valid indices, normalized normals and unchanged anatomical bounds.
2. **Embedded tail-root construction:** the tail root is buried inside the body, so its internal base disk is not needed. Added an optional `cap_base` parameter to the shared tapered-tail generator and disabled only the triceratops base cap; the tyrannosaur retains its closed tail. Increased the triceratops root section to 0.47 m radius / 1.0 vertical ratio and aligned the pivot to Y=1.32. The expected triceratops tail mesh is now 241 unique vertices and 1,380 indices (460 triangles), with 20 open root-ring vertices. Strengthened the attachment regression to require an open root, a 0.18 m buried root and at least 0.03 m overlap margin at the rear pelvis plane.
3. **Evidence/test alignment:** updated the fixed-route tail close-up and route regression to aim at the actual Y=1.32 pelvis pivot. Extended the tail test to require body and tail to share the same per-animal hide material while different animals retain different materials. Clarified assertions to describe the open root ring rather than a capped tail.

The current PR branch has new commits after the last successful CI head. The geometry and test changes have been source-checked, but the new Godot regressions, Windows export and updated close-up have **not yet run** on this latest head. Do not merge until both workflows pass and the new 54–55 s close-up is inspected. No FPS gain is claimed.

AAA remains **not achieved**. The inspected capture still shows low-poly silhouettes, flat procedural surfaces, sparse ground cover and simple lighting; CI uses Mesa llvmpipe/OpenGL Compatibility, not a declared target GPU. Next: run the full Godot validation and Windows preview on the new head, inspect the tail seam, then continue with the highest-impact world-quality issue revealed by the fixed-scene matrix.


### 29 Nov visual correction — open tail root rejected by the actual #239 render

The fresh Windows Build #239 artifact on head `e9439999336cfd3bbf2dc51ae259b866dbd858e6` was downloaded and inspected at the 40 s herd close-up (1280×720, 30 FPS, 57.6 s total). The body-loft smoothing and reduced upward curve passed all geometry tests, but the rendered close-up exposed a clear vertical slab: with an open tail root, the closed rear body cap remained visible through the tail opening at the oblique camera angle. This is a real visual failure despite the open-root overlap test passing.

Corrective response on the same PR branch:

- Restore the triceratops tail's base cap; keep it fully buried inside the body rather than leaving a hollow opening. The tyrannosaur's default capped tail is unchanged.
- Move the triceratops pivot deeper to local Z 1.43 / Y 1.32, increase the root radius to 0.50 m, and reduce upward curvature to 0.04 so the tail still covers the rear pelvis plane with the required 0.03 m margin.
- Update the attachment regression to require the capped 12×20 tail (242 vertices / 1,440 indices), a buried cap center and ring, the same rear-plane overlap margin, and the 0.18 m minimum burial.
- Retarget the fixed camera and route regression to the revised tail pivot at world Z -50.57.

The open-root design is explicitly rejected; the new capped-root geometry and route have not yet run through Godot or Windows CI. Reinspect the next 40 s close-up before merge. No FPS gain is claimed. AAA remains not achieved.


### 29 Nov visual correction — continuous pelvis-to-tail sleeve after #241

Downloaded and inspected the #241 Windows preview (76.63 s, 1280×720, 30 FPS) and diagnostics. The route trace confirms `herd_close` at elapsed 52.01 s and `herd_tail_close` at 54.65 s. The capped-root render still showed a distinct vertical planar boundary at the pelvis/tail junction. The previous #241 capture did not include a dedicated tail still in the diagnostics bundle; the raw video was inspected around the tail waypoint. The visible boundary remains a blocker.

The next correction changes the topology instead of moving a cap repeatedly:

- Extend the triceratops body loft into a short 0.36 m tail-root sleeve ending at local Z 2.08.
- Leave that sleeve's rear ring uncapped; the capped animated tail starts at local Z 1.50 inside the body and passes through the sleeve, so its outer surface covers the sleeve boundary.
- Use a 16×20 tail mesh (322 unique vertices / 1,920 indices) with 0.46 m root radius, 0.02 upward curve and the same per-animal hide material.
- Keep the body loft indexed and smooth. Its new topology budget is 1,037 unique vertices / 6,132 indices; the regression requires one uncapped 28-vertex rear ring.
- Update the tail regression to verify the buried cap, body-ring containment and at least 0.03 m overlap at the sleeve end. Retarget the route to the actual local pivot Z 1.50 / Y 1.32.
- The Windows workflow now checks all 18 route stops and captures `preview-herd-tail-close.png` separately from the head close-up.

The capped-sleeve change, revised tests and new dedicated capture are committed to PR #18 but have not yet passed CI or been visually inspected. The previous #241 frame is not evidence that the new sleeve works. Keep PR open until the new 18-stop build passes and the dedicated tail frame is inspected.


## 2026-11-29 — remove the planar triceratops tail-root cap

Reviewed the latest PR #18 head `b8f52a1bd65168a76c61360533ef14900deefb88`, its Godot validation/export #244 and Windows Build #247. Both workflows completed successfully on that exact head. Downloaded the matching Windows preview and diagnostics; the route completed all 18 stops in 74.8 seconds and produced `preview-herd-tail-close.png` at 1280×720. The dedicated still was inspected at full size and as a crop: a distinct vertical planar slab remains at the tail root. The prior test checked that the capped root was buried in the pelvis, but it did not model what the oblique camera actually sees through the open rear sleeve. The geometry is not visually accepted.

Three corrective passes on the existing PR branch:

1. **Render diagnosis:** matched the visible vertical plane to the capped tail root viewed obliquely from the west flank. The current body already has an uncapped rear sleeve extending to local Z 2.08; the tail begins at Z 1.50. The earlier failed open-root experiment had a capped body rear and is not the same topology. With both the body sleeve and tail root open, the surfaces can overlap without a planar disk.
2. **Topology correction:** call the shared tapered-tail generator with `cap_base=false` only for the triceratops. The tyrannosaur and the generic tail test retain their capped roots. The triceratops tail therefore changes from 322 vertices / 1,920 indices to 321 vertices / 1,860 indices (16×20 side rings plus the tip cap). The open body sleeve remains unchanged and continues past the tail root.
3. **Regression and evidence alignment:** update the triceratops attachment test to require exactly 20 open root-ring vertices and no root-center cap, retain root-ring containment within the pelvis cross-section, and test that every one of the 28 body-sleeve rear-ring vertices is enclosed by the tail ring at the sleeve end. Correct the stale 17-stop diagnostic text to 18 stops. No tolerance was relaxed.

The new source/test changes have been committed to the same PR branch. Godot validation, Windows export and a fresh render are pending on the new head. The #247 image is evidence of the defect in the previous topology, not evidence for the correction. Keep PR #18 open until the new dedicated tail still is inspected. CI continues to use Mesa llvmpipe/OpenGL Compatibility; no target-GPU performance result is available. AAA remains not achieved.


### 29 Nov follow-up — open root alone did not remove the visible junction

Inspected the fresh Windows Build #250 diagnostics for head `d23ae7211bdbfc30073c37342b76674d13d68513`. The 18-stop route completed in 55.84 seconds; Windows x86_64 export and artifact uploads succeeded. The new `preview-herd-tail-close.png` still shows a vertical shading/geometry boundary at the pelvis-to-tail transition. The open-root topology removed the planar root disk, but it did **not** make the visible junction seamless. This correction is therefore not accepted as a final visual fix.

A third corrective pass targets the remaining likely contributor: the animated tail pivot was yawing by ±0.085 rad at its root, moving the 0.46 m ring by as much as roughly 39 mm relative to the stationary pelvis sleeve. Reduce the authored triceratops root sway to ±0.01 rad (maximum ring displacement about 4.6 mm) while retaining the slow tail-tip motion. Add a regression bound that rejects root sway above 0.01 rad or a 5 mm root displacement. Correct the success diagnostic to say the root is open, not capped.

The new sway bound and diagnostic change are committed after the #250 capture; they have not yet passed CI or been rendered. This is a testable hypothesis, not a confirmed fix. If the next dedicated still still shows a clear seam, the next step is to align the body sleeve end and tail root as one shared 28-sided boundary with matched normals, rather than continue adjusting cap or pivot offsets. Keep PR #18 open. No target-GPU performance or AAA claim.


### 29 Nov — shared open-ring boundary after the #252 sway experiment

Inspected the #252 Windows Build still from head `00eee5ffbd2e104c847fb431decd9c63fed3f07d`. The tail-root seam remained visible even after opening the root and reducing yaw sway to ±0.01 rad. The open-root and low-sway experiments are therefore both insufficient on their own. The latest change replaces the intersecting sleeve with an edge-connected body/tail boundary.

Implementation:

- End the body loft at local Z 1.50, Y 1.32, half-width/half-height 0.46 m. The final body profile's radius derivative is matched to the tail taper (approximately -0.218 m per metre); its centerline tangent is also matched to the tail's small upward curve.
- Build the triceratops tail with 16 rings × 28 sides, a 0.46 m root radius, zero root rib and no base cap. Its first 28 vertices exactly coincide with the body's final 28 open-ring vertices after the tail pivot transform.
- Build/cache the body and tail mesh pair once for the herd. Average the two generated normals at each of the 28 shared boundary positions and write the same normal into both meshes. Per-animal hide materials remain separate.
- Keep tail sway at ±0.005 rad (about 2.3 mm maximum root-ring displacement) to preserve the shared edge while retaining a small tip motion.
- Rewrite the attachment regression to require exact position matching and dot-product-normal agreement at all 28 boundary vertices, plus open root topology, shared immutable herd meshes, per-animal materials and bounded sway. Update the torso minimum-length assertion for the shorter, anatomically integrated body.

The body/tail geometry and regression changes are committed to PR #18. Godot validation #253 and Windows Build #256 are running on the latest head; the earlier #251 validation was for the preceding code snapshot and is not final evidence. Inspect the new dedicated tail still before accepting the change. The latest screenshot is still pending. No FPS or AAA claim is made; target-GPU and independent whole-game evaluation remain blocked.


## 2026-11-29 — tangent-matched tail root and tucked limb origins

Reviewed current `main` (base SHA `2b544751c94ecbb444b94a1b557df96e5ae0aeab`), open PR #18, open issues (none), and the latest successful branch workflows #254 and #257 on head `c4d34d3101254032978b7b55f5a3ba386469abbd`. Downloaded the actual #257 diagnostics artifact (1280×720) and inspected `preview-herd-tail-close.png`. The tail and pelvis silhouettes are connected, but the close still contains a conspicuous angular panel at the hindquarter junction. The frame does not by itself prove whether all of that panel is from the tail boundary or the proximal hind-limb loft, so this pass addresses both measurable transitions rather than claiming the visual issue is closed.

Three sequential development passes:

1. **Tail tangent continuity:** the last body control ring before the shared boundary was too broad for the first tail segment's radial taper. Adjusted the final pre-boundary body profile to center Y 1.321064 and half-width/half-height 0.481635, retaining the shared 0.46 m endpoint ring. Analytically evaluated the actual Catmull–Rom final interval and first tail segment: body radial slope -0.215310 versus tail -0.215315; body centerline slope +0.017557 versus tail +0.017555. Added a mesh-derived regression that extracts the final two body rings and first two tail rings and checks both slope deltas (0.025 radial, 0.006 centerline) in addition to the existing exact boundary position/normal checks.
2. **Hind/fore limb emergence:** the rendered still shows the upper limb roots projecting laterally as a fin-like panel. Narrowed the embedded top rings (front 0.18×0.20 m; hind 0.20×0.22 m), then let the next ring flare gradually (front 0.25×0.27 m; hind 0.27×0.29 m). Moved the four limb pivots from X ±0.78 to ±0.58 so the proximal attachment sits under the barrel rather than outside the torso silhouette. Distal limb profiles, toes, claws, sole-height solver and diagonal gait remain intact.
3. **Regression coverage:** extended `tests/test_triceratops_tail.gd` with ring-derived radial/centerline tangent checks; extended `tests/test_triceratops_legs.gd` to enforce a narrow embedded root followed by a controlled flare; updated `tests/test_triceratops_gait.gd` to use and assert the revised ±0.58 m pivot line. These focused tests are already included in `.github/workflows/godot-validation.yml`, so no duplicate workflow step was added.

Files changed in this pass: `scripts/world.gd`, `tests/test_triceratops_tail.gd`, `tests/test_triceratops_legs.gd`, `tests/test_triceratops_gait.gd`, and this log. A local Python calculation of the authored control-point derivatives passes both new numeric tolerances. The GitHub Actions runner is the only available Godot 4.4.1 runtime here; the current #254/#257 successes apply to the **previous** head `c4d34d3`, not these new edits. Fresh Godot validation, Windows x86_64 export, and a new `preview-herd-tail-close.png` are required before accepting the change. No new render has been inspected for this pass.

AAA remains **not achieved**. The inspected frame still shows a stylized, low-poly dinosaur, broad procedural ground, sparse vegetation, simple materials and software rendering (Mesa llvmpipe/OpenGL Compatibility). No target-GPU performance result or independent whole-game art review exists. Next: verify the current PR head and new CI, inspect the next tail-root/hip still, then continue the broader desert/settlement/vegetation quality matrix.


### 29 Nov visual rejection — undersized limb roots in Windows Build #262

Downloaded the #262 diagnostics artifact for the exact tested head `6a935b9702189550b121b3056b141a31b8a4f1da` and inspected its actual `preview-herd-tail-close.png` at 1280×720. The narrowed roots and inward-shifted pivots made the legs read as disconnected stumps, with visible dark gaps at the torso junction. The experiment is rejected; passing mesh-boundary tests did not predict the rendered attachment.

Corrective rollback on the same PR branch:

- Restore the established ±0.78 m limb pivot line and original fore/hind proximal radii. Keep the existing distal lofts, toes, claws, terrain-contact solver and diagonal gait.
- Replace the overly restrictive "narrow root" assertion with a minimum/maximum proximal radial-extent guard (0.30–0.39 m) and a bounded change into the next ring, so a future optimization cannot silently recreate the detached-stump result.
- Keep the independent pelvis/tail tangent adjustment and mesh-derived tangent regression from the preceding pass; the #262 render used those changes, but because its limb-root experiment was rejected, a fresh post-rollback render is still required to evaluate the tail and hip together.

The #259 Godot validation and #262 Windows Build both succeeded on the pre-rollback head `6a935b9`; they do **not** validate the rollback commits below. New CI and a fresh fixed-route capture are required on the current branch head. The image is evidence of the failed narrow-root experiment, not evidence for the rollback.

No AAA claim. The animal still has simplified procedural forms and obvious low-poly proportions; target-GPU performance and independent whole-game visual review remain unverified.


## 2026-12-01 — smooth indexed dinosaur body and limb lofts

Reviewed the actual default branch, open PR #18, latest branch head `9c095267d7e1ad30544632b6179e9ce0e7742140`, recent workflow runs, PR discussion and current visual evidence. The default `main` remains `2b544751c94ecbb444b94a1b557df96e5ae0aeab`; PR #18 is open and has not been merged. No open Issues were found.

Downloaded and inspected the real diagnostics artifact from Windows Build #266 (run `46299333146`, exact head `9c095267d7e1ad30544632b6179e9ce0e7742140`). Its dedicated `preview-herd-tail-close.png` is 1280×720. The tail and pelvis silhouettes meet, but the triceratops fore/hind limbs still read as planar, faceted blocks. Source inspection identified a concrete cause: the triceratops leg loft, tyrannosaur body loft and tyrannosaur leg loft emitted a separate vertex for each triangle corner and called `generate_normals()` without first indexing coincident ring vertices. The triceratops torso, by contrast, already indexes its shared ring vertices before normal generation.

Three sequential implementation passes on the existing PR branch:

1. **Tyrannosaur torso and hind limbs:** call `SurfaceTool.index()` before normal generation in `_make_tyrannosaur_body_mesh()` and `_make_tyrannosaur_leg_mesh()`. Expected topology is 794 unique body vertices / 4,752 indices (1,584 triangles) and 162 unique leg vertices / 960 indices (320 triangles). This preserves the existing ring geometry and triangle counts while allowing adjacent faces to share averaged normals.
2. **Triceratops fore/hind limbs:** apply the same indexed-ring normal generation in `_make_triceratops_leg_mesh()`. Expected topology is 322 unique vertices / 1,920 indices (640 triangles) for each leg, retaining all authored profiles, foot contact, toes, claws and gait pivots.
3. **Regression and CI:** update the existing body/leg tests to assert exact indexed budgets, valid indices, non-degenerate triangles and finite normalized normals. Add `tests/test_dinosaur_loft_smoothing.gd` to check adjacent circumferential normals on representative rings for the tyrannosaur torso/leg and both triceratops leg variants; add it to the Godot validation workflow.

Changed files: `scripts/world.gd`, `tests/test_triceratops_legs.gd`, `tests/test_tyrannosaur_anatomy.gd`, `tests/test_tyrannosaur_legs.gd`, new `tests/test_dinosaur_loft_smoothing.gd`, `.github/workflows/godot-validation.yml`, and this log. No third-party assets were added.

The previous CI head `9c095267` had successful Godot validation/export #263 and Windows Build #266. Those results do not validate this new commit. Source-anchor and expected-topology calculations were checked while preparing the patch; the new Godot tests, Windows export and fresh visual capture are pending on the new head. Inspect the next dedicated tail/hip still before accepting the smoothing change; normal continuity tests alone are not visual proof.

AAA remains **not achieved**. The inspected capture still shows low-poly silhouettes, angular limb/body transitions, sparse procedural ground cover and simple lighting. CI uses Mesa llvmpipe/OpenGL Compatibility, not a declared target GPU. Target-GPU performance, the full desert/settlement/animal/weather control-scene matrix and independent whole-game visual evaluation remain open blockers.


## 2026-12-02 — seat triceratops limb roots beneath the shoulder/hip barrel

Reviewed default `main` at `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, open PR #18, its current branch head before this pass (`ada5c1e2deca21d2ffd15c9aae63142c2de23945`), the prior Godot validation/export #264, Windows Build #267, and the latest inspected `preview-herd-tail-close.png`. No open repository Issues were found. The #267 close-up showed the tail/pelvis silhouette connected and the indexed shading improvement visible, but the proximal limbs still read as separate blocks with a hard torso intersection. The earlier narrow-root experiment was visually rejected, so this pass deliberately preserves the original broad root radii.

Three sequential development passes:

1. **Shoulder/hip envelope and attachment placement:** widened the authored body loft around the forelimb and hindlimb stations, added an intermediate pelvis profile to keep the rear taper controlled, and moved the four pivots from X ±0.78 m to ±0.60 m. The original broad root radii remain unchanged (0.31 m forelimb, 0.35 m hindlimb); no distal profiles, toes, claws, foot-contact solver, gait amplitude, or tail boundary control points were changed. The final two body profiles at Z 1.42/1.50 remain unchanged, preserving the existing tail-root tangent regression. The body loft now has 41 longitudinal rings × 28 sides plus its front center: 1,149 unique vertices and 6,804 indices (2,268 triangles). A local profile-envelope calculation predicts nominal top-ring burial margins of about 92 mm at the forelimbs and 76 mm at the hindlimbs; the new Godot regression measures the actual terrain-adjusted pivots rather than trusting that estimate.
2. **Body-envelope regression:** added `tests/test_triceratops_limb_emergence.gd`. It builds the live triceratops, finds all four actual leg pivots and meshes, slices the actual body loft at each root-cap height, and requires at least 45 mm of lateral burial while enforcing the broad fore/hind root radii. Updated `tests/test_triceratops_body.gd` for the new 41×28 topology and `tests/test_triceratops_gait.gd` for the ±0.60 m pivot line. Added the new test to Godot validation.
3. **Fixed visual checkpoint and camera safety:** added the 19th route stop `herd_limb_close`, a west three-quarter view aimed at the lead animal's near forelimb emergence. Extended `tests/test_preview_route.gd` to validate the target, 8–9.5 m framing distance, safe transition from the tail view, monotonic exit to herd clearance, and the revised 27.75-second camera-travel budget. Updated Windows Build to require the new waypoint and capture/upload `preview-herd-limb-close.png` alongside the existing fixed diagnostic stills.

Changed files: `scripts/world.gd`, `tests/test_triceratops_body.gd`, `tests/test_triceratops_gait.gd`, new `tests/test_triceratops_limb_emergence.gd`, `tests/test_preview_route.gd`, `.github/workflows/godot-validation.yml`, `.github/workflows/windows-build.yml`, and this log. No external assets or unverified licenses were introduced.

Source inspection confirmed the expected 41-ring/1,149-vertex/6,804-index topology. A local calculation of the exact route coordinates sampled 21 positions on both tail→limb and limb→clearance transitions: the closest non-lead herd member remains at least 8.73 m away, and the lead-animal distance increases from 8.73 m to 22.14 m on the exit. The four terrain-adjusted limb-root samples give nominal body-envelope burial margins of 79.6–104.8 mm. A further tangent calculation caught that placing the new pelvis control profile after the original Z 1.28 profile would alter the final Catmull–Rom derivative; the intermediate profile was moved to Z 1.20 and the original Z 1.28 profile restored. The measured radial-slope delta is now 0.0000047 and the centerline-slope delta 0.0000021, within the existing tail regression tolerances. These are source/math checks, not Godot runtime tests or rendered visual acceptance.

Source/route correction commit: `5a95201fc0db07d3a85b9ddb6386d4f649c8bbb3`. The GitHub connector currently returns no workflow-run records or combined status checks for this exact head, so the new Godot suite, Windows export and limb close-up capture are **not yet verified**. Do not infer success from the previous #264/#267 runs. Keep PR #18 open until a Godot validation/export and Windows Build on this exact source are available and the actual new `preview-herd-limb-close.png` is inspected.

AAA remains **not achieved**. This is a targeted anatomy/diagnostic improvement, not a finished animal or whole-game visual-quality result. CI's last inspected renderer was Mesa llvmpipe/OpenGL Compatibility; no target-GPU performance result, full representative weather/lighting scene matrix, or independent whole-game review is available.

## 2026-12-03 — recess proximal triceratops limb caps after CI exposed a real overlap failure

Reviewed current `main` (repository default branch), PR #18 and its exact head `d2aef66f35fa4e5e9699652f6850cbcb72482205`, open issues (none), both workflows and the actual Windows Build #268 diagnostics. Godot validation #265 imported the project and passed the torso and leg tests, then failed the new limb-emergence regression at the first body-slice containment assertion. Windows Build #268 independently passed on the same head and produced the 19-stop 1280×720 software-rendered preview. I downloaded and inspected `preview-herd-limb-close.png`: the proximal limbs still show hard, block-like caps against the body; this is a real visible defect, not merely a theoretical test issue.

Three sequential corrective passes:

1. **Geometry:** lowered the proximal closed-cap plane of both triceratops limb lofts from local Y=0.22 to Y=0.04, keeping fore/hind root radii (0.31/0.35 m), all lower profiles, feet, toes, gait and terrain contact unchanged. This recesses the root closure 0.18 m farther into the torso instead of narrowing the leg or adding a cosmetic collar.
2. **Regression alignment and diagnostics:** updated `test_triceratops_limb_emergence.gd` to measure the new Y=0.04 cap ring. Failure output now identifies the exact limb, pivot, cap height and measured body-slice width/margin, so any remaining failure is actionable rather than a generic containment message.
3. **Evidence and workflow audit:** verified that Windows Build #268 on the previous head did complete all 19 route waypoints and exported the Windows package, while Godot validation #265 failed before the smoothing, remaining anatomy tests and export steps. Confirmed the Windows workflow captures and uploads both tail and limb close-ups. The diagnostic image is evidence of the pre-fix state only; no new render or passing test is claimed for the two corrective commits below.

Commits: geometry `4c22872f49d7e96a0b98e08da18ea8601588a09e`; regression `9f2b2a98afeff0815bbb22ac6ddb3cf4e02536d4`. Next: wait for Godot validation and Windows Build on the updated PR head; inspect the new limb still. If the test still fails, use its reported pivot/slice values to correct the actual envelope rather than relaxing the 45 mm threshold. PR #18 remains open and must not be merged until both workflows pass and the new frame is reviewed.

AAA remains **not achieved**. Build #268 used Mesa llvmpipe/software rendering; there is no declared target GPU benchmark, full representative weather/lighting matrix, or independent whole-game visual evaluation. The screenshot still shows a stylized, low-detail animal and simple ground/vegetation materials. No protected RDR2 assets were used.


## 2026-12-04 — correct the limb-root body envelope and make the live regression precision-safe

Inspected default `main` at `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, PR #18 at `668cf2204d57dcdc1f1d6f5eade7b5f8503af3d7`, the exact-head workflow runs, combined status, PR diff and the current source for the triceratops body/leg lofts. Godot validation run #268 on that exact head failed; the prior narrative had incorrectly left this result as pending. Windows Build had passed on the same head, but that does not validate the Godot regression.

Three sequential passes:

1. **Body envelope:** widened only the five shoulder/rib/hip control-profile half-widths surrounding the four limb stations (fore region 1.00→1.16 m; transition 1.00→1.12 m; mid-body 0.96→1.12 m; hip 1.02→1.18 m). The tail's final two control profiles and shared 28-vertex tail boundary are untouched. Broad limb radii, pivots, feet, toes, gait and terrain contact remain unchanged. This is a geometric correction to the measured body envelope, not a cosmetic cover.
2. **Regression sampling:** the body-slice helper previously required exactly 28 vertices within a 0.1 mm Z bucket. That assumption was brittle after indexed mesh construction and float conversion. It now groups within 1 mm and requires at least 24 ring samples before evaluating the elliptical slice. The 45 mm minimum burial margin remains unchanged; no threshold was relaxed.
3. **Evidence/continuation:** recorded the exact failure state, changes and required acceptance gate. The new commits are not yet covered by CI or a new rendered close-up. The next validation must report the per-limb measured margin; if any margin fails, correct that profile using the measured pivot/slice rather than weakening the assertion.

Changed files: `scripts/world.gd`, `tests/test_triceratops_limb_emergence.gd`, and this log. No external assets were added.

Commits: `78c85e9` (body envelope), `48337ce` (precision-safe regression). Godot validation and Windows export/build are still required on the resulting branch head, followed by visual inspection of the newly captured `preview-herd-limb-close.png`. AAA remains **not achieved**; target-GPU performance and independent whole-game visual evaluation are unavailable.


## 2026-12-05 — repair triceratops leg regression assumptions

Continued from PR #18 head 4a44e34a7bda16fb596acb0a6d6ec3d2e5b21c40 after inspecting the exact GitHub Actions results. Godot validation run 271 failed in the pre-existing `test_triceratops_legs.gd` step, before the newer limb-emergence test ran. The failing assertion required a 1.20 m vertical AABB although the authored loft runs from Y=0.04 to Y=-1.12 (1.16 m); its next root-width assertion sampled Y=0.22, which is above the loft's top cap and could never match a vertex. The Windows Build run 274 passed on that same head and exported the game plus preview/diagnostic artifacts.

Three sequential regression-test passes were completed on the PR branch:

1. **Match bounds to authored dimensions:** replace the impossible 1.20 m height requirement with measured minimum bounds appropriate to the 1.16 m profile, while tightening the required horizontal width/depth and retaining the ground-plane check.
2. **Sample actual proximal loft rings:** replace exact floating-point Y equality at the obsolete 0.22 m level with an X-radius measurement over narrow bands around the authored 0.04 m cap and -0.02 m emergence profile. Keep explicit fore/hind width limits and report measured widths on failure.
3. **Protect the weight-bearing foot silhouette:** assert that the loft retains the authored forward toe-pad projection and rear heel extent, rather than relying only on total AABB size.

Changed only `tests/test_triceratops_legs.gd` in this repair. The geometry in `scripts/world.gd` was not altered: the evidence points to stale test assumptions, not a proven mesh defect. Source edits were committed to the existing PR branch in three sequential commits. No local Godot runtime is available in this session, so the corrected regression has not been executed here. Require fresh Godot validation and Windows export on the new HEAD, then inspect the newly generated limb close-up. AAA remains unachieved; software-rendered CI capture is not target-GPU performance evidence.


## 2026-12-06 — keep triceratops limb roots inside the torso while adapting to terrain

Reviewed current `main` (2b544751c94ecbb444b94a1b557df96e5ae0aeab), PR #18 head `786e02c8b09e89b1b0ca573ae7d43a9dc71cf7ae`, open issues, exact-head workflow runs, job steps/logs and the previous Windows diagnostics. Godot validation #275 imported the project and passed torso and leg-mesh tests, then failed the live limb-emergence check for pivot 0: local pivot Y=-0.241163, cap Y=-0.2012, and sampled body half-width 0.0000 m. Windows Build #278 succeeded on that head and exported the Windows package plus preview video and diagnostics; these artifacts predate the corrective commits below.

The failure exposes a coordinate/rigging problem, not a reason to weaken the 45 mm overlap threshold: the terrain solver translated the entire limb pivot vertically, moving its closed proximal cap away from the torso envelope on uneven ground. Corrected this by keeping the proximal datum at local Y=1.12 and applying a bounded vertical reach scale to the complete leg pivot assembly. This preserves the cap's position beneath the shoulder/hip shell while allowing the foot/toe assembly to reach the sampled ground. The scale is clamped to 0.75–2.5 to avoid pathological terrain discontinuities.

Three sequential implementation passes:

1. **Rig correction:** added `_triceratops_leg_vertical_scale()`; `_triceratops_leg_pivot_y()` now returns the fixed anatomical root datum. Each leg pivot scales vertically around that datum instead of being translated away from the torso.
2. **Live containment regression:** calculate the cap's actual scaled local height, require the root datum and bounded reach scale, and retain the original 45 mm lateral burial requirement for all four legs.
3. **Ground-contact regression:** update the scale-aware sole equation to validate the scaled assembly at herd scales 0.66, 0.78 and 1.0; retain existing topology, broad-root, toe/claw and foot-silhouette assertions.

Changed files: `scripts/world.gd`, `tests/test_triceratops_limb_emergence.gd`, `tests/test_triceratops_legs.gd`, and this log. Commits: `a555b422` (anchored rig and reach scale), `7c7c2151` (live cap containment), `24eb5368` (ground-contact regression). GitHub Actions should run against the resulting branch head; no result for these commits is claimed yet. Require the limb-emergence and leg tests to pass, complete Godot validation and Windows export, then inspect the newly generated limb close-up before accepting the change. Vertical scaling is a practical terrain accommodation; inspect for visible leg proportion distortion in the capture and refine to a skeletal/segment solution if necessary.

AAA remains **not achieved**. CI's prior renderer was software Mesa llvmpipe; no target-GPU performance evidence or independent whole-game visual evaluation exists. No third-party or protected RDR2 assets were added.


## 2026-12-07 — verify anchored triceratops limb rig and harden terrain-contact regressions

Continued from PR #18 head `bf6c26ab18139ec3c3f70b91f9f9405924850106`. Verified repository main remains `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, PR #18 remains open, and there are no standalone open issues. Exact-head GitHub Actions are now complete: Godot validation/export #279 passed all 29 scripted regression steps, headless main-scene launch and Windows x86_64 export; Windows Build #282 also passed and produced the Windows package, gameplay preview and diagnostics.

The actual `preview-herd-limb-close.png` from #282 was downloaded and inspected at 1280×720. The fore/hind legs remain attached to the torso in this view and the fixed-route shot is now available for repeatable comparison. However, the animal is still visibly stylized/low-poly: the shoulder and knee transitions read as separate angular masses, the skin is broad flat shading, and ground/vegetation detail is sparse. This is not a photorealistic result and is not AAA evidence. The preview renderer is the CI software-rendering path, not a target GPU.

Three follow-up passes on the same review branch:

1. **Regression control-flow correction:** inspection found the sole-height assertion in `tests/test_triceratops_legs.gd` emitted an error but did not immediately return. Added the missing return so a failed ground-plane assertion cannot fall through and be reported as a passing test.
2. **Terrain reach coverage:** expanded the scale-aware solver regression from one fixed terrain offset to three offsets at each of the three herd scales (0.66, 0.78 and 1.0). Each case verifies the fixed 1.12 m proximal datum, the 0.75–2.5 reach clamp and exact sole contact for offsets deliberately inside the clamp. Failure output includes scale, root height, ground height and measured reach/sole height.
3. **Evidence and continuation:** recorded the exact-head CI success and the inspected visual limitations. The new test changes require a fresh exact-head Godot validation and Windows Build before acceptance; #279/#282 validate the prior head only.

Changed files in this follow-up: `tests/test_triceratops_legs.gd` and `DEVELOPMENT_LOG.md`. Commits: `13a2ce39` (fail-fast sole assertion), `34d2f677` (multi-offset terrain coverage), followed by this evidence log commit. No production geometry or external assets were changed.

Next: validate the new test commits on the exact branch head, inspect the next identical limb close-up for leg-proportion distortion, then replace whole-leg vertical scaling with a segment/joint-aware solution if the frame reveals stretched anatomy. AAA remains **not achieved**. A target-GPU benchmark, full weather/lighting checkpoint matrix, representative route review on target hardware and independent whole-game art evaluation remain unavailable.


## 2026-12-08 — terrain-reach solver boundary regressions

Started from the exact PR head `3753d96d30b6e56e898ca3e29551901f36107061`. Reviewed current `main` (`2b544751c94ecbb444b94a1b557df96e5ae0aeab`), PR #18, open issues, recent Actions and the live triceratops leg/tail tests. Exact-head Godot validation and Windows Build both completed successfully on 2026-12-07 (runs #282 and #285 respectively). The Windows workflow includes the fixed 19-stop route and emits close-up frames; CI renderer is software Mesa, not target GPU evidence.

Three sequential test-quality passes:

1. Retained the nine reachable terrain/animal-scale combinations and exact sole-contact assertions already in the leg regression.
2. Added explicit upper/lower clamp boundary cases for deliberately impossible terrain discontinuities. These assert deterministic clamping and intentionally do not claim exact contact outside the solver's reachable range.
3. Added a dimensional check of the local reach formula at all three herd scales: `(1.12 + 0.6 / size) / 1.12`. During review, an initial draft incorrectly expected equal world-space reach across differently sized animals; corrected it before validation to compare against the actual dimensional formula.

Changed `tests/test_triceratops_legs.gd` only for this pass. Production geometry and gameplay were not altered. The new commits are awaiting fresh Godot validation and Windows export. Do not treat the previous successful artifacts as validation of these test changes. Next: inspect the fresh limb close-up and decide whether the global vertical stretch should be replaced with a segmented joint rig; visual proportion remains an explicit acceptance gate. AAA remains unachieved; target-GPU benchmarking and independent whole-game review remain blockers.


## 2026-12-09 — repair GDScript parse failure in terrain-reach regression

Continued from the exact PR #18 merge-check failure. Godot validation #284 and Windows Build #287 both checked out synthetic merge commit `00d1311ae2ca81aa34250db70b23f0eb58c639cf` (PR head `f5cb4dca` merged into main `2b544751`) and failed before tests or export. The concrete parser error was `Cannot infer the type of "expected_reach"` at `tests/test_triceratops_legs.gd:99`. The Windows workflow failed at script validation for the same reason; no gameplay capture or executable was produced.

Three sequential corrective passes:
1. **Parser repair:** explicitly typed `expected_reach` as `float`, avoiding inference from a dynamically typed expression in Godot 4.4.1.
2. **Dimensional regression hardening:** calculate the expected local drop separately, reconstruct the world-space drop from the generated local reach scale and animal scale, and assert finite/clamped reach plus the reconstructed world-space distance. This tests the actual scale conversion rather than only duplicating the expected expression.
3. **Evidence/continuation:** recorded the exact failing merge SHA, error location, failed workflow IDs, absence of fresh artifacts, and the requirement to rerun both workflows on the new exact head.

Commits: `1114501d` (explicit float type), `70554463` (reconstructed world-space reach assertion), followed by this log entry. No production geometry, gameplay, or protected assets were changed. Godot is not installed in the authoring environment; fresh engine parsing, regression execution, Windows export and rendered close-up remain pending GitHub Actions. AAA remains **not achieved**.


## 2026-12-11 — exact-head recovery and verification of terrain-reach repair

Resumed from the last known PR #18 head and re-read the live repository state before making changes. main is still 2b544751c94ecbb444b94a1b557df96e5ae0aeab; PR #18 remains open, based on that main, and its head is still 136a6c5c0cf3d722de8d60da104d65671b9aa065. The repository's latest main commit is still dated 2026-11-27; the PR branch contains the follow-up work. No standalone open issues were returned; the PR itself is the outstanding review item.

Three sequential review passes were completed:

1. **Exact-head CI recovery:** queried the Actions run for the exact PR head. Godot validation and Windows export run #285 completed successfully on 2026-12-09. Its single job passed project import/script parsing, the triceratops torso/leg/emergence/body-loft/head/gait/frill/tail regressions, rock LOD/collision, building/interior tests, terrain/material/vegetation tests, tyrannosaur and skin tests, preview-route checks, headless main-scene launch, Windows x86_64 export, and artifact upload. This supersedes the earlier session's assumption that the parser repair was still awaiting CI. Run: https://github.com/langermkyt-create/DUST-DINOSAURS/actions/runs/48364740644.

2. **Implementation-to-regression cross-check:** inspected tests/test_triceratops_legs.gd, tests/test_triceratops_limb_emergence.gd, and the corresponding functions in scripts/world.gd. The reach solver computes (1.12 + (root_height - ground_height) / maxf(animal_scale, 0.001)) / 1.12, clamped to 0.75–2.5. The nine in-range terrain/animal-scale combinations check the fixed 1.12 m proximal datum and sole contact; two extreme offsets check both clamp limits; the scale checks reconstruct the expected world-space drop for herd scales 0.66, 0.78 and 1.0. The live emergence regression checks all four broad proximal roots remain embedded at least 45 mm inside the body envelope. These source-level checks are consistent with the successful exact-head CI result. The test validates the current whole-leg vertical scaling strategy, not joint articulation or visual proportions.

3. **Artifact and evidence audit:** downloaded the run #285 artifact. GitHub reports one unexpired artifact, DUST-DINOSAURS-Windows (34,099,519 bytes, SHA-256 c0a83e9fab2dfece6977fec20df87403d807a17246f82522b8de4342b9b32bba); the ZIP contains only DUST & DINOSAURS.exe. It does not contain a preview video or diagnostic PNGs, so this run cannot support a new visual inspection. Do not claim that the limb proportions were visually accepted. The CI runner is ubuntu-latest; no target-GPU performance evidence is present.

No production geometry, gameplay or external assets were changed in this pass. AAA remains **not achieved**. Next work should add a deterministic, side-on limb close-up to the Windows artifact (or restore the diagnostics bundle), inspect the actual rendered leg proportions, and only then decide whether the global vertical stretch must be replaced with segment/joint-aware articulation. Target-GPU benchmarking, the full weather/lighting and settlement control-scene matrix, and independent whole-game visual evaluation remain open blockers.



## 2026-12-12 — harden terrain reach input and correct evidence lineage

Three sequential passes on the existing PR #18 branch:

1. **Solver guard:** inspected `_triceratops_leg_vertical_scale()`. Its previous `maxf(animal_scale, 0.001)` prevented division by zero but converted zero/negative animal scales into extreme reach requests before clamping. The solver now returns neutral scale 1.0 for non-finite terrain heights, non-finite animal scale, or animal scale <= 0.001. Valid positive scales retain the existing dimensional formula and 0.75–2.5 safety clamp.
2. **Regression:** added explicit zero and negative animal-scale cases, requiring a finite neutral result. Existing nine contact cases, two terrain clamps, three valid herd-scale dimensional checks, topology and toe/claw checks remain unchanged.
3. **Evidence lineage:** verified the exact PR branch against Actions artifact metadata. The 2026-12-06 Windows Build #282 and Godot validation #279 both ran on `bf6c26ab18139ec3c3f70b91f9f9405924850106`, not the previously reported `136a6c5c`. Both jobs passed. The Windows run uploaded a 38,638,110-byte executable artifact, a gameplay-preview MP4 (6,459,630 bytes), and preview diagnostics (6,149,079 bytes); these are pre-guard captures and must not be presented as validation of today's changes. Correct the earlier 2026-12-11 entry's head/artifact statement: its referenced #285 run belongs to a different historical branch state and is not the latest PR #18 evidence.

Changed files: `scripts/world.gd`, `tests/test_triceratops_legs.gd`, and this log. Commits: `dd17d6d3` (solver guard), `0fc7e136` (regression). GitHub Actions should validate the new branch head after this update. No local Godot runtime is available here, so today's new cases are not yet executed. The existing #279/#282 results prove only the pre-guard head. No visual inspection of today's code is claimed.

Next: inspect exact-head CI and preview artifacts, then view the same herd-limb close-up. The current whole-leg vertical scaling remains provisional until rendered proportions are accepted; if visibly distorted, replace it with a segment/joint-aware rig rather than weakening the containment/contact tests. Target-GPU performance, full fixed-scene matrix and independent whole-game visual review remain blockers. AAA is **not achieved**; no third-party or protected RDR2 assets were added.



## 2026-12-13 — exact-head visual review of triceratops, rock and saloon

Resumed from PR #18 and verified the live refs before review: main remains `2b544751c94ecbb444b94a1b557df96e5ae0aeab`; the PR branch contains commit `cdd3995a6bfad460bac7eefdefa702023eba8b88`. No standalone open issues were returned; PR #18 remains open.

Three sequential review passes were completed against the exact branch-head build:

1. **Code and CI pass.** Re-read the terrain reach guard and the complete leg regression. The guard returns neutral reach for non-finite terrain/scale inputs and non-positive or degenerate animal scale; valid positive scales retain the 0.75–2.5 clamp. Queried Actions by exact SHA `cdd3995a`: Godot validation #289 and Windows Build #292 both completed successfully. All 34 Godot validation/export steps passed, including triceratops torso, legs, limb emergence, indexed loft, head, gait, frill and tail tests; terrain, rock LOD/collision, architecture/interior, vegetation, skin, preview-route checks; headless launch; and Windows x86_64 export. The Windows workflow passed script validation, runtime capture, export and all artifact uploads.

2. **Triceratops rendered-art pass.** Downloaded and opened the actual #292 diagnostics artifact (artifact ID `16630616349`, 6,185,362 bytes; SHA-256 `15dca4604d17a7a649e4f2b0451367342fc4bd67bc5ffec227b09927d7c3436c`). Inspected `preview-herd-limb-close.png`, `preview-herd-tail-close.png` and `preview-herd-close.png` at 1280×720. The close-up confirms the current procedural model still has visibly abrupt, cuff-like limb/body transitions, small detached-looking toe/claw pads, and a long tail that reads as a thin flat wedge from this view. The whole-leg vertical reach scale passes mathematical/contact tests but the rendered proportions and joint transitions are not visually accepted. Do not merge on the basis of CI alone. Next anatomy task: replace the complete-limb vertical stretch with a segment/joint-aware deformation or locally articulated limb profile while retaining proximal containment and sole-contact regressions; add a fixed side-on neutral/stride comparison to the diagnostics.

3. **World-art pass.** Inspected `preview-rock-close.png` and `preview-saloon-interior.png` from the same exact-head artifact. The rock has readable layered red sandstone bands and a strong silhouette, but large smooth/faceted areas and a visibly sharp lower cut remain. The saloon establishes a coherent warm timber interior and bar, but the shot is very dark, repetitive, and sparse in secondary furnishing/material detail; the light source is harsh and the room lacks convincing depth cues. These are concrete next art targets, not claims of final quality. The capture runtime log confirms Mesa llvmpipe/OpenGL 4.5 software rendering; Vulkan surface support was unavailable and SSAO/SDFGI/SSIL were disabled. This is a real rendered CI capture, but not target-GPU evidence.

Evidence lineage correction: the #289 and #292 results are the first successful exact-head runs for `cdd3995a`; the older #279/#282 results belong to `bf6c26ab` and must not be used to validate the later solver guard. The #292 preview and diagnostics are current for `cdd3995a`. The 17-stop preview route completed in 57.59 seconds and produced the limb/tail close-ups, saloon interior and rock frames.

No production geometry was changed in this review because the screenshots expose a clear art/rigging problem that should be addressed deliberately rather than patched with arbitrary primitive additions. Updated this log with the exact evidence and a specific continuation gate. AAA remains **not achieved**. Target-GPU frame-time/memory measurements, a complete fixed-scene weather/time-of-day matrix, and independent whole-game visual evaluation remain outstanding. No third-party or protected RDR2 assets were introduced.


## 2026-12-15 — soften the triceratops tail taper

Continued PR #18 from its live head after checking main, the open PR, CI history and the prior exact-head visual review. The previous diagnostics identified a long tail that read as a thin wedge. The body/tail open-ring weld, 28-vertex normal matching, 16 longitudinal rings and root tangent checks were already in place; this pass changes only the longitudinal radius profile, not the pelvis attachment datum or shared boundary.

Three sequential passes:

1. **Tail geometry:** softened the procedural radius exponent from 1.35 to 1.20. The root radius and first-order taper remain close to the existing pelvis tangent tolerance, while more volume is retained through the middle of the tail. Geometry remains original procedural content.
2. **Regression:** extended `test_triceratops_tail.gd` to check complete loft rings, monotonically decreasing radius and a minimum mid-tail profile radius. The capped tip center is intentionally excluded from ring-only measurements. Existing exact boundary, normal, material-sharing, scale/yaw and sway checks remain intact.
3. **Test correction and evidence gate:** corrected the ring iteration to exclude the merged cap-center vertex at the terminal Z plane; this avoids treating the cap as a 28-vertex loft ring. CI must now execute the updated regression and Windows export, then produce a fresh fixed-route tail close-up before the change can be visually accepted.

Changed files: `scripts/world.gd`, `tests/test_triceratops_tail.gd`, and this log. Commits: `ad0daf4c`, `9ba055d4`, `fd19092d`. No local Godot runtime or target GPU is available in this authoring environment, so no local test, export, rendered image, or performance improvement is claimed. AAA remains **not achieved**. Continue by inspecting exact-head Godot validation and Windows preview artifacts; if the taper regression or root-tangent tolerance fails, correct the profile rather than weakening attachment tests.


## 2026-12-16 — restore mid-tail volume after preview inspection

Inspected the exact-head #297 diagnostics artifact from commit a876d8d78fab23d76d3e4a2a0b773a667f9c5bb1. The actual `preview-herd-tail-close.png` confirms that the pelvis seam is attached, but the long middle section still reads as a flat, narrow wedge; the limb close-up also shows hard visual segmentation at the upper leg transitions. The previous #294 Godot validation and #297 Windows export succeeded on that pre-change head, and #297 uploaded Windows, Gameplay Preview and Preview Diagnostics artifacts.

Three sequential implementation passes on the same PR branch:

1. **Tail profile:** add a restrained `sin(PI*t)^2` midsection fullness envelope (25% maximum). It has zero derivative at the root and tip, preserving the existing pelvis boundary and first-order root tangent while retaining more volume through the middle.
2. **Regression:** raise the minimum measured mid-tail radius from 0.19 m to 0.24 m. Existing monotonic taper, 28-vertex boundary, normal matching, root tangent, per-animal material and bounded-sway checks remain in place.
3. **Evidence gate:** record the inspected artifact and distinguish pre-change CI from validation still required for the new head. The next Godot validation and Windows preview must pass, and the newly captured fixed-route tail close-up must be visually inspected before accepting the shape.

Changed files: `scripts/world.gd`, `tests/test_triceratops_tail.gd`, and this log. The geometry and test commits are `998a3c0b` and `23b4cf64`; this entry records the review gate. No claim is made that the new geometry has rendered or passed CI yet. AAA remains **not achieved**; limb emergence, skin response, environment art, target-GPU performance and independent whole-game evaluation remain open.


## 2026-12-17 — Tail tangent regression correction

- Audited PR #18 at head `d06c99cb3d3167b9c26995587e846281efaade12` and inspected Godot validation run #296.
- The new tail test failed at the shared pelvis boundary: measured radial slopes were `-0.2153` (pelvis) and `-0.1683` (tail). The fuller-midsection exponent `1.20` changed the root derivative, contrary to the earlier comment.
- Calibrated the tail taper exponent to `1.535` so the zero-slope fullness envelope can add midsection volume without changing the intended first-order boundary profile; tightened the regression tolerance from `0.025` to `0.005`.
- Pending fresh Godot validation, Windows export, and a new preview capture. No visual acceptance is claimed until the new render is inspected.


## 2026-12-18 — restore the triceratops mid-tail silhouette after CI regression

Reviewed the current main, PR #18, open issues, exact-head CI and the Windows preview artifact for branch head `bdcd17fd`. Godot validation #50118022761 imported the project and passed the body, leg, limb-emergence, loft-smoothing, head, gait and frill regressions, then failed `test_triceratops_tail.gd`: the measured mid-tail radius did not exceed 0.24 m. The Windows build #50118022815 succeeded and produced executable, preview and diagnostics artifacts, but its success does not override the failed validation.

Three sequential corrective passes on the existing PR branch:

1. **Profile correction:** reduced the tapered-tail exponent from 1.535 to 1.35. This restores volume through the middle while keeping the same zero-slope fullness envelope at both ends; the root tangent remains close to the pelvis profile.
2. **Numerical regression:** retain the 0.24 m minimum and additionally compare the measured seventh ring against the authored 1.35-power profile within 3 mm. The failure message now reports measured and expected radii rather than only a generic wedge warning.
3. **Evidence and acceptance gate:** record the exact failed check, the successful-but-not-validating Windows artifact, and the requirement to rerun both workflows and inspect the new fixed-route close-up on the corrective head.

The corrective source/test/log commits are on this branch. No new Godot test, Windows export, or post-fix render has yet run for these commits. AAA remains not achieved; software-renderer captures and target-GPU performance/independent whole-game evaluation remain blockers.


## 2026-12-19 — recover mid-tail volume while preserving the pelvis tangent

The exact-head Godot validation #300 failed in the triceratops tail regression; Windows Build #303 passed but is not a substitute for the failed validation. The test job stopped at the tail step, so later environment tests did not execute. The earlier 1.35 taper exponent restored the measured mid-tail radius but moved the root radial derivative away from the pelvis value calibrated at exponent 1.535. Reworked the independent fullness envelope instead: retain exponent 1.35 for the minimum-volume constraint and raise the zero-derivative midsection fullness amplitude from 0.25 to 0.42. Since sin²(PI*t) has zero derivative at t=0 and t=1, this adds mid-tail volume without changing the analytic root derivative. Updated the exact seventh-ring expected-radius regression to use the same authored amplitude and retained the 3 mm measurement tolerance. This is a source/math correction only; fresh Godot validation and Windows preview on the new exact head are still required. No post-fix render has been inspected. AAA remains unachieved.


## 2026-12-20 — preserve the discrete pelvis tangent before mid-tail fullness

Reviewed exact-head Godot validation #50516267620 for `7fc7e589`. Body, leg, limb-emergence, loft-smoothing, head, gait and frill tests passed; the tail regression then failed with measured root radial slopes `-0.2153` (pelvis) and `-0.1753` (tail). The 0.42 `sin²(PI*t)` envelope has zero analytic derivative at the root, but the mesh/test use finite rings: its value at the first non-root ring changes the measured secant slope. The earlier comment incorrectly treated the analytic derivative as sufficient evidence for the discrete mesh.

Three sequential corrective passes:

1. **Mesh profile:** retain the 1.35 taper exponent and 0.42 fullness amplitude, but remap the fullness envelope to start at the first non-root ring. The first pelvis-to-tail interval therefore remains on the unmodified taper, matching the test's discrete root-slope measurement; the envelope then fills the middle.
2. **Regression expectation:** calculate the seventh-ring expected radius from the same delayed envelope, retaining the 0.24 m minimum, 3 mm profile tolerance, monotonic taper, shared 28-vertex boundary and tangent checks.
3. **Evidence record:** document why the prior analytic argument was insufficient and require exact-head Godot validation, Windows export and a fresh tail close-up before visual acceptance.

This change is source/math-derived, not yet validated by Godot. No post-fix render is available. AAA remains unachieved; software-renderer evidence, target-GPU performance and independent whole-game review remain outstanding.


## 2026-12-23 — exact-head visual review and proximal-cap regression

Reviewed the actual diagnostic ZIP from Windows Build #308 for head `5fcbe66d2a506e7965dec4c1152845e0f514425b` (created 2026-12-22 17:07 UTC). Godot validation #305 and Windows Build #308 both completed successfully. Inspected the 1280×720 tail close-up, limb close-up, sandstone close-up and saloon interior.

Three passes:
1. **Animal visual review:** tail/pelvis gap is not visible in the reviewed side frame, but the proximal limb roots still show hard cap/shading boundaries and narrow dark gaps. A width-only body-envelope assertion does not prove that the entire closed cap perimeter is buried.
2. **Regression strengthening:** extended `tests/test_triceratops_limb_emergence.gd` to sample every proximal cap perimeter vertex against the local torso loft cross-section. The test now rejects cap vertices reaching the torso envelope boundary, in addition to the existing minimum 45 mm width margin, broad root, anchored datum and terrain-scaled reach checks. This is a conservative geometric containment guard, not a substitute for rendered visual review.
3. **Environment/evidence review:** documented the broad flat-topped faceted sandstone silhouette, repeated soil response, sparse repeated vegetation and sparse saloon interior in `quality-reviews/2026-12-23-fixed-route-review.md`. These become subsequent art priorities after the limb seam.

The regression change is committed as `420603d3dee111441f539d8405e64feb25fa79d3`. It is the current PR #18 head; no workflow run is visible for this exact new head yet. The prior successful #305/#308 results apply only to `5fcbe66d`, not to the new assertion. Do not merge until the new head passes Godot validation and Windows export and the updated limb close-up is inspected.

The reviewed CI renderer is Mesa llvmpipe/OpenGL Compatibility, not target hardware. AAA remains **not achieved**; target-GPU performance, full weather/lighting and world-scene coverage, and independent whole-game visual evaluation remain open.


## 2026-12-24 — correct limb-cap containment coordinates

Resumed from the live PR #18 head `420603d3dee111441f539d8405e64feb25fa79d3` after checking `main` (`2b544751c94ecbb444b94a1b557df96e5ae0aeab`), the open PR, exact-head Actions and prior evidence. The latest limb-cap regression introduced on 2026-12-23 measured each cap vertex using its limb-local X coordinate without adding the pivot's left/right offset. Since the pivots are at X = ±0.60 m, this could falsely classify both caps as centered beneath the torso and was not a valid full-perimeter containment test.

Three sequential passes:

1. **Coordinate-space correction:** transform each cap vertex with `pivot.transform * vertex` into the animal-local frame before comparing it with the body loft. This includes the pivot translation, vertical reach scale and any local rotation/scale, while the mesh child is authored at zero local transform.
2. **Cross-section correction:** compute both X and Y centers of the sampled torso ring and normalize the transformed cap point relative to that center. The previous helper centered only the Y axis; the new ellipse test now uses the measured cross-section center in both dimensions.
3. **Evidence and acceptance gate:** preserve the existing four-limb, 45 mm lateral burial, broad-root and anchored-datum checks. Record that the latest Windows Build #310 succeeded and uploaded preview/diagnostic artifacts for the pre-correction head, while Godot validation #307 was cancelled before installation/import and ran no tests. Fresh Godot validation, Windows export and a new limb close-up are required on the corrected head.

Changed file: `tests/test_triceratops_limb_emergence.gd`. Commit: `d5fe0e66778bc32eb6f65680333eb563e11801c4`. No local Godot runtime is available in this authoring environment, so the new regression has not been executed here. The prior #310 Windows preview is not evidence for the coordinate correction. AAA remains **not achieved**; CI still uses Mesa llvmpipe and there is no target-GPU benchmark or independent whole-game art evaluation.



## 2026-12-25 — replace invalid fixed-Z limb-cap sampling with triangle-plane intersections

Resumed from the exact live PR #18 head `c45a70a76f26e1184891d42c9ff0998c5c8599c9`. Verified `main` remains `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, PR #18 is open, and no standalone open issues are listed. Exact-head Godot validation #310 failed in the newly added limb-emergence regression: the torso-slice helper returned zero samples for the first proximal cap. The exact-head Windows Build #313 succeeded and uploaded the executable, preview video and diagnostics, but cannot override the failed validation.

Three sequential passes:

1. **Failure diagnosis:** inspected the failed job log and the actual triceratops body/leg loft generators. The body is a swept loft with depth varying around each ring; its vertices do not share a constant Z plane. Grouping body vertices by near-identical Z therefore cannot reconstruct the torso cross-section at each cap point. This was a test-geometry assumption error, not evidence that the limb itself failed containment.
2. **Regression correction:** replaced fixed-Z vertex grouping and the approximate ellipse test with direct intersections of the indexed torso triangles against each proximal cap sample's Y/Z plane. Barycentric interpolation produces the left/right X bounds of the actual mesh at that point. The transformed cap vertex must remain at least 10 mm inside both bounds. Existing four-limb, 45 mm lateral burial, broad-root, anchored datum and terrain-reach assertions remain unchanged.
3. **Evidence and acceptance gate:** recorded the exact failure, its geometric cause, and the requirement to rerun Godot validation plus Windows export on the new exact head. The successful #313 preview is pre-correction and must not be used to visually accept this change.

Changed file in the corrective commit: `tests/test_triceratops_limb_emergence.gd`. Commit: `5a1490a095d9cce7989be194f53953e48f263e22`. This authoring environment has no local Godot runtime, so the new triangle-intersection regression has not been executed locally. No new render or performance result is claimed. AAA remains **not achieved**; CI still uses software rendering and target-GPU performance, the full weather/settlement/animal scene matrix, and independent whole-game visual evaluation remain open blockers.

Next: inspect exact-head CI for `5a1490a0`; if the triangle-plane intersection test fails, diagnose its first failing cap vertex from the emitted values rather than weakening the containment threshold. If it passes, inspect a fresh limb close-up from that same HEAD before considering the rig visually accepted.


## 2026-12-26 — instrument exact limb-cap containment failure

Resumed from PR #18 and verified the current main base remains 2b544751c94ecbb444b94a1b557df96e5ae0aeab; PR #18 is still open, and the repository has no standalone open issues. The exact prior head 1a8199035496fbbbe4c0a2b88f1cf92a9db75068 has Godot validation run #312 failed and Windows Build #315 passed. The Windows run uploaded the executable, gameplay preview and diagnostics, but those artifacts cannot override the failed geometry test.

Three sequential passes:

1. **Failure diagnosis:** retrieved the exact job log for Godot validation #312. Project import, continuous torso anatomy and leg/terrain tests passed. The limb-emergence test failed on pivot 1 with checked=0; later tests and export were skipped. The failure was localized to the new projected-triangle cross-section test, not to script parsing or the earlier anatomy tests.
2. **Diagnostic instrumentation:** added a per-cap-vertex failure report that distinguishes (a) no torso triangle covering the sample's Y/Z projection from (b) a sample lying outside the resulting X envelope. It records the leg, cap vertex index, animal-local point, measured bounds and clearance. The existing 10 mm surface clearance, 45 mm envelope burial, four-limb requirement and broad-root checks remain unchanged; no threshold was weakened.
3. **Evidence and next gate:** confirmed the diagnostic test file is present on the PR branch and committed the instrumentation. The current diagnostic commit is 50a7517f555fb5750618bd6afea0e1567eb11e8f. At the time of this log update, GitHub had not yet exposed a workflow run for this new exact commit. No new test pass or visual acceptance is claimed. The previous #315 artifacts belong to 1a819903 and are pre-instrumentation.

Changed file in the diagnostic commit: tests/test_triceratops_limb_emergence.gd. Next: inspect exact-head Godot validation after it appears. Use the emitted first failing point to decide whether projected-triangle coverage is missing due to projection degeneracy or whether the cap genuinely reaches beyond the torso. Preserve physical containment thresholds; correct the geometry/query, not the assertion. If the test passes, inspect a fresh limb close-up from that same head.

AAA remains **not achieved**. CI renders through software Mesa; target-GPU performance, representative weather/lighting and world-scene coverage, and independent whole-game art evaluation remain outstanding.


## 2026-12-27 — move hind limb roots onto the pelvic barrel

Resumed from PR #18 head `c84b9fd442037b7290aa464c856a9ad121e23db2`. Checked current `main` (`2b544751c94ecbb444b94a1b557df96e5ae0aeab`), latest PR head, open issues and exact-head GitHub Actions. Godot validation run #51981360322 failed after import, torso and leg tests passed; the limb-emergence test reported the first real containment violation on hind pivot 1: the cap sample was at animal-local `(-0.491844, 1.207333, 1.331891)`, while the torso intersection bounds were `(-0.495523, 0.495518)`. Windows Build #51981360320 succeeded, but its artifact is not validation of the failed geometry assertion.

Three sequential passes:

1. **Geometry diagnosis and correction:** traced the failing sample to the hind-leg root at Z=0.98. Its proximal cap extends to approximately Z=1.33, where the body loft has already narrowed into the tail transition (body half-width profile falls to about 0.48 m). The hind limb was therefore attached too far back on the tapered pelvis. Moved the hind root forward to Z=0.45 so its broad proximal cap intersects the wider pelvic barrel; fore roots remain at Z=-0.86. Terrain contact is still sampled beneath each relocated foot, and the original limb loft dimensions and clearance thresholds are unchanged.
2. **Regression strengthening:** extended the live four-limb test to assert the authored fore/hind attachment stations (Z=-0.86 and Z=0.45) before checking every proximal cap vertex against actual indexed torso triangle intersections. Kept the 10 mm surface clearance and 45 mm lateral burial requirements; no test threshold was weakened.
3. **Evidence and acceptance gate:** recorded the exact failing point, the geometric cause, and the need for fresh exact-head Godot validation, Windows export, and a visually inspected limb close-up. The prior successful Windows build is explicitly treated as pre-fix evidence only.

Changed files: `scripts/world.gd`, `tests/test_triceratops_limb_emergence.gd`, and this log. No local Godot runtime is available in this authoring environment; the corrective tests and render must be confirmed by GitHub Actions before acceptance. AAA remains **not achieved**. Continue from the exact corrective head and inspect its first Godot validation result; if containment still fails, use the next emitted point to refine the root station without relaxing physical margins.


## 2026-12-28 — inspect limb close-up and tighten evidence framing

Resumed from the live PR #18 head `a9c16f4bbf305e113eb9f6433c4d1c0094c299e5`. Verified `main` remains `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, PR #18 is open and 132 commits ahead with no divergence, no standalone open issues are listed, and exact-head Godot validation plus Windows Build both completed successfully on 2026-12-27. Godot validation passed all 31 listed steps, including the four-limb emergence regression, dinosaur anatomy, desert vegetation/material, architecture/interior, rock LOD/collision, route framing, launch and Windows export. Windows Build produced gameplay preview and diagnostics artifacts.

Downloaded and inspected the actual 1280×720 `preview-herd-limb-close.png` and `preview-herd-tail-close.png` from Windows Build #52146357046. The shots confirm the current cap-containment assertions pass on that head, but they also reveal that the limb inspection frame is too wide to judge the shoulder transition cleanly; hard, plate-like boundaries remain visible around the upper limb roots. This is a visual limitation, not a failed test, and the old image does not validate any subsequent route edits.

Three sequential passes:

1. **Evidence review:** confirmed the exact-head CI results and inspected the real diagnostics images rather than relying on prior summaries. The limb stop leaves the lead animal about 8.7 m from the camera, so the image spends too much of its 1280×720 frame on empty foreground/background for close anatomy review.
2. **Control-route correction:** moved only the `herd_limb_close` camera origin from X=-39.5 to X=-36.5 (Z=-50.0 unchanged), reducing the horizontal distance to the lead animal while preserving the authored target at the near forelimb. No gameplay camera, model geometry, animation or world placement changed.
3. **Regression and evidence gate:** tightened the route-safety regression's maximum lead-animal distance from 9.5 m to 7.5 m throughout the tail-to-limb transition; the existing 5.5 m minimum and 8 m secondary-herd clearance remain. The next exact-head Godot validation and Windows preview must pass, and the new limb close-up must be visually inspected before accepting the framing.

Changed files: `scripts/world.gd`, `tests/test_preview_route.gd`, and this log. Commits: `868228ff` (camera framing), `4d19d5b0` (route regression). The final log update is being committed separately. No new render or performance result exists yet for these route changes. AAA remains **not achieved**: the inspected animal still has visibly segmented limb/body transitions and simplified skin response; CI uses Mesa llvmpipe rather than target hardware, and whole-game independent visual review plus target-GPU performance remain outstanding.

Next: verify exact-head CI for the new route commits, inspect the updated limb frame, and then address the actual geometry/material transition rather than treating a better camera angle as an art fix.


## 2026-12-29 — reconcile limb close-up route assertion with authored camera

Resumed from the live PR #18 head `01c6cf9989ea0bfbee6f67877d5fdccb90bac39f`. Rechecked default branch `main` at `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, PR #18 (open, based on main), the open issue list (none), and both exact-head workflow runs from 2026-12-28: Windows Build #52350985202 and Godot validation/export #52350985514. Both failed in script validation / preview-route regression before any new preview capture or Windows executable export.

Three sequential passes:

1. **Failure localization:** read both failed job logs and the full `tests/test_preview_route.gd` plus the authored `herd_limb_close` waypoint in `scripts/world.gd`. All preceding Godot regressions passed, including torso, legs, limb emergence, loft smoothing, head, gait, tail, rock LOD/collision, building/interior, terrain, materials, vegetation and tyrannosaur tests. The route test then failed because its final limb-distance assertion still demanded 8.0–9.5 m, while the authored camera had intentionally been moved closer to `Vector3(-36.5, ..., -50.0)`; its horizontal distance from the lead herd center `(-31,-52)` is about 5.85 m. The route-transition helper already enforces the matching 5.5–7.5 m range. This was an internally contradictory test, not evidence that the scene geometry regressed.
2. **Targeted correction:** changed only the final `herd_limb_close` horizontal-distance assertion and its diagnostic text to the same 5.5–7.5 m band already enforced across the tail-to-limb transition. Kept the 8 m clearance from the two other herd members and the authored camera target unchanged. The edit is committed as `a67e1471f2752c291661486b291031d6443e6a3a`.
3. **Review and evidence gate:** confirmed the replacement is limited to the stale final assertion; no gameplay camera, animal geometry, animation, route waypoint, or physical threshold was altered. A fresh exact-head Godot validation and Windows Build must now run. The failed #52350985202/#52350985514 runs produced no new gameplay preview or executable, so no visual acceptance is claimed for this correction.

Changed file: `tests/test_preview_route.gd`. Continue from the new branch HEAD, inspect exact-head CI, then inspect the newly generated `preview-herd-limb-close.png` before accepting the camera framing. If route safety fails, preserve the 5.5 m lead-animal minimum and 8 m secondary-herd clearance; do not weaken either.

AAA remains **not achieved**. Current CI uses software rendering rather than a declared target GPU, no target-hardware benchmark exists, and the full representative weather/lighting/world route matrix plus independent whole-game visual evaluation remain open blockers.


## 2026-12-30 — remove visible proximal cap plates from triceratops limbs

Resumed from the live PR #18 head `acc1df6440c38f3a019f4f45473939769c655f5e`. Rechecked the repository default branch, PR #18 metadata, open issues and exact-head GitHub Actions. The repository default branch is `main`; PR #18 remains open, based on main at `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, with no standalone open issues. Godot validation run #52574008325 and Windows Build #52574008312 both passed on exact head `acc1df64`. Godot completed all 34 job steps, including the triceratops limb-emergence and route regressions, and exported the Windows x86_64 executable. Windows Build uploaded the executable, gameplay preview and preview diagnostics.

Downloaded the actual `DUST-DINOSAURS-Preview-Diagnostics` artifact (run #52574008312) and inspected `preview-herd-limb-close.png`, `preview-herd-tail-close.png`, `preview-rock-close.png` and `preview-saloon-interior.png`. The 1280×720 limb image shows four distinct flat, polygonal proximal disks protruding from the body shell; the previous containment regression proved their perimeter sat inside the torso envelope but did not prove the disk itself was hidden. The tail close-up still reads as a separate broad taper, the sandstone has large faceted planes and repeated strata, and the saloon remains sparse. Runtime log confirms Mesa llvmpipe/OpenGL Compatibility, with Vulkan surface extension unavailable and SSAO/SDFGI/SSIL disabled; these captures are visual diagnostics only, not target-GPU performance evidence.

Three sequential passes:

1. **Evidence review:** correlated exact-head CI success with the real limb close-up. Identified the visible planar root caps as the immediate artifact, not a camera or route failure.
2. **Geometry correction:** changed `_make_triceratops_leg_mesh()` so the proximal shoulder/hip ring is open and remains buried inside the torso. Removed only the proximal cap fan; retained the distal sole cap, all loft side faces, limb radii, pivots, terrain contact and gait. Commit: `acd09301750b6af93d010c635a2ccfb998578932`.
3. **Regression and evidence gate:** extended `tests/test_triceratops_limb_emergence.gd` to fail if the proximal cap center vertex is present, while retaining the existing full perimeter/body intersection checks, 10 mm surface clearance and 45 mm burial requirement. Commit: `a69a698db7fd37e71f7ec80857984e579c5695da`. This prevents a future reintroduction of the visible cap disk without weakening containment.

Changed files in this follow-up: `scripts/world.gd` and `tests/test_triceratops_limb_emergence.gd`. The documentation update is committed separately. The new open-root mesh and added regression have **not yet run** in Godot or Windows CI, and no post-change screenshot exists. Do not treat the previous #52574008312 image as evidence that the new geometry is fixed. Next: run full Godot validation and Windows export on the new exact head, inspect the refreshed limb close-up for remaining intersection seams or silhouette pinching, and correct the mesh if the body/limb overlap exposes an open gap.

AAA remains **not achieved**. Current CI uses software Mesa llvmpipe, no target-GPU benchmark exists, and the inspected dinosaur, sandstone and saloon images still show substantial geometry/material/detail limitations. Independent whole-game visual evaluation and the representative weather/lighting/settlement/animal scene matrix remain outstanding.


## 2026-12-31 — align the triceratops leg regression with the intentionally open proximal root

Reviewed current `main` (still `2b544751c94ecbb444b94a1b557df96e5ae0aeab`), PR #18 head `b32bfd9d20589782b49588cae14cb00386dfa354`, latest commit history, open issues (none), and exact-head GitHub Actions. Godot validation #321 failed at the older `test_triceratops_legs.gd` assertion; the immediately following limb-emergence test was skipped. Windows Build #324 succeeded on the same head and produced the Windows export plus gameplay and diagnostics artifacts. The Godot job log shows the failing assertion still required 322 vertices / 1,920 indices (640 triangles), which describes a capped proximal ring and contradicts the already-published geometry change.

Three sequential passes:

1. **Failure diagnosis:** inspected the exact failing job log and the live `_make_triceratops_leg_mesh()` generator. Its 16 × 20 loft has 320 ring vertices and one distal sole center. The proximal ring is deliberately open; the side wall contributes 600 triangles and the distal sole cap contributes 20, for 620 triangles / 1,860 indices and 321 welded vertices.
2. **Regression correction:** changed only the stale topology assertion in `tests/test_triceratops_legs.gd` from 322 vertices / 1,920 indices to 321 / 1,860. The existing surface continuity, bounds, index validity, non-degenerate triangles, normalized normals, proximal width, toe/claw and terrain-contact checks remain unchanged. The separate `test_triceratops_limb_emergence.gd` still checks the proximal center is absent and the ring remains buried within the torso.
3. **Evidence and handoff:** recorded the exact failure, derived topology counts and next acceptance gate here, then added a PR #18 engineering comment. The updated branch head is `0ba95a9733660f305306f975d64fafc2eb727df3`; source structure and expected topology were re-read from that exact head. New Godot validation and Windows export have not yet run on this follow-up head.

Do not merge until the new exact-head Godot validation passes all tests, Windows export is green, and fresh limb/tail close-ups are inspected for gaps, pinching and hard intersections. The 2026-12-30 Windows artifact is valid only for the prior head. AAA remains **not achieved**; CI still uses a software renderer for visual capture, and target-GPU performance plus independent whole-game visual review are outstanding.


## 2027-01-01 — smooth indexed saguaro tube shading

Resumed from the exact live PR #18 branch head `b4bb4af1b1900d255dc03a813e9890b77b7cb757`. Rechecked `main` at `2b544751c94ecbb444b94a1b557df96e5ae0aeab`, PR #18, open issues, recent commit history and exact-head workflows. Godot validation run #53007806940 and Windows Build #53007807064 both passed on `b4bb4af1b1900d255dc03a813e9890b77b7cb757`. The validation job completed the full 34-step sequence, including all dinosaur, rock, interior, terrain, material, vegetation and route tests, then exported the Windows x86_64 executable. Windows Build uploaded the gameplay preview and diagnostics. Downloaded the exact-head diagnostics artifact and inspected the real 1280×720 `preview-herd-limb-close.png`; the limb cap regression is no longer visible in that frame, but the saguaro silhouettes still read as visibly faceted tubes in the same scene. This is a new, directly observed environment-quality target, not a claim that the full environment is accepted.

Three sequential passes:

1. **Saguaro geometry review:** traced the cactus builder in `scripts/world.gd`. Each tube triangle was emitted with duplicated vertices, while per-quad vertex colors also differed between neighboring faces. `generate_normals()` therefore had no shared vertices over which to average normals; the UV shader already contains the rib/areole/spine variation, so the geometry-level per-quad tint was redundant.
2. **Geometry/shading correction:** made the tube and cap vertices attribute-identical, moved the UV-driven rib variation fully to the existing shader, and called `SurfaceTool.index()` before `generate_normals()`. This welds matching position/UV/color vertices and allows continuous normals around and along the tube without adding geometry or changing the authored cactus silhouettes. Commit: `f91d7375110121991a585ec8a980e93c41aaca01`.
3. **Regression coverage:** updated `tests/test_saguaro_detail.gd` to require a welded indexed mesh, valid triangle indices, per-vertex UV/normal buffers and normalized finite normals while preserving the three variant, shader-token, UV-domain and height checks. The existing CI workflow already invokes this test. Commit: `0335e96961979c094f2d0eb540b270ac7b0f36bd`.

Changed files: `scripts/world.gd`, `tests/test_saguaro_detail.gd`. The new exact-head Godot validation, Windows export and refreshed cactus screenshot have not yet run. Do not claim the smooth-shading improvement is visually accepted until the new `preview-herd-limb-close.png` is inspected; check for any UV seam, cap shading discontinuity or branch-root artifacts. The CI runner uses software Mesa rendering and is not target-GPU performance evidence.

AAA remains **not achieved**. Target-hardware frame-time/VRAM benchmarks, full weather/lighting and settlement acceptance routes, and independent whole-game visual evaluation are still missing. Continue from the exact new PR #18 branch head and run the complete validation/export workflow before further art changes.
