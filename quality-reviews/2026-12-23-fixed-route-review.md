# 2026-12-23 — fixed-route visual review of PR #18

## Evidence identity

- Branch: `automation/2026-11-27-triceratops-tail-attachment`
- Exact head reviewed: `5fcbe66d2a506e7965dec4c1152845e0f514425b`
- Godot validation run #305: completed successfully.
- Windows Build run #308: completed successfully.
- Diagnostic artifact: `DUST-DINOSAURS-Preview-Diagnostics`, created 2026-12-22 17:07 UTC, SHA-256 `79b40b1e2b773f53a730a791633a22d1aced4523625132672077c4a8ffb27f43`.
- Captured frames: 1280×720. The run uses Mesa llvmpipe / OpenGL Compatibility, not a declared target GPU.

## Pass 1 — animal silhouette and attachment

Inspected `preview-herd-tail-close.png` and `preview-herd-limb-close.png` from the exact-head diagnostics.

Observed:
- The tail is connected to the rear body in the captured side view; the former open air gap is not visible at this framing.
- The animal remains visibly stylized and low-poly at close range.
- The proximal limb transitions show obvious hard cap/shading boundaries and narrow dark gaps beneath the torso. The limb-emergence geometry test passing does not prove a visually seamless anatomical blend.
- Toe/claw shapes read as separate stacked pieces at this distance.

Acceptance work still required:
- Inspect the leg loft root and body envelope together in world space at all four attachment points.
- Replace abrupt closed-cap intersections with a continuous shared/overlapping skin transition, not extra decorative primitives.
- Add a rendered close-up for each front/rear near-side attachment and test multiple herd scales/yaws.
- Preserve exact terrain sole contact and gait clearance.

## Pass 2 — environment materials and rock silhouette

Inspected `preview-rock-close.png`.

Observed:
- The near sandstone outcrop has a broad, nearly flat top and large faceted planes; its stratification reads as repeated horizontal bands rather than irregular sedimentary layers.
- The ground is dominated by a repeated procedural orange surface with little visible fine-scale breakup at this camera distance.
- Cacti and low shrubs are sparse and strongly repeated in silhouette.

Next improvements:
- Make the rock profile less table-like using coherent erosion and strata displacement while retaining collision/LOD bounds.
- Add scale-consistent micro-normal/roughness variation to sandstone and soil without high-frequency noise aliasing.
- Improve vegetation species/size/spacing variation using deterministic seeds and preserve batching/LOD.

## Pass 3 — interior, evidence and acceptance gate

Inspected `preview-saloon-interior.png`, the runtime log and waypoint trace.

Observed:
- The saloon route reaches the interior and frames the back bar, but the room reads as a sparse stage set: large uninterrupted wall/ceiling areas and a single dominant shelf.
- The control route does not yet include a representative broad daylight/night/weather comparison or a full settlement exterior-to-interior material pass.
- The successful workflows establish parse/test/export success only; they do not establish target-GPU performance or AAA visual quality.

Next work:
1. Prioritize the limb-to-torso visual seam as the next anatomy defect.
2. Keep the 19-stop route fixed for before/after comparison.
3. Add a dedicated limb-root crop and quantitative screen-space seam/coverage diagnostics where feasible.
4. Only after anatomy is accepted, return to sandstone strata and saloon prop/material density.
5. Declare no visual pass without inspecting a fresh frame from the exact commit.

## Status

CI #305 and #308 passed on the reviewed head. The artifact is real and was inspected. AAA is **not achieved**. Mesa software rendering, missing target hardware/performance measurements, incomplete environment/weather control matrix, and lack of independent whole-game review remain explicit blockers. No third-party or RDR2-derived assets were added.
