# Rendered preview review — 2026-12-22

## Exact source and CI evidence

This review is tied to PR #18 head `58f8cc50a32088dff3f540ac73fe90012b646acb`, not to `main` (which remains `2b544751c94ecbb444b94a1b557df96e5ae0aeab`).

- Godot validation and Windows export workflow run #304: completed successfully.
- Windows Build run #307: completed successfully.
- The validation job completed all 34 listed steps, including the triceratops torso, legs, limb-emergence, loft smoothing, head, gait, frill and tail regressions, the world regressions, headless scene launch and Windows x86_64 export.
- Diagnostics artifact #17379342616 was downloaded and inspected. It was generated 2026-12-20 and is retained until 2026-12-27.
- The capture is 1280×720 and uses Mesa llvmpipe/software rendering; it is not target-GPU performance evidence.

## Three review passes

1. **Animal attachment:** inspected `preview-herd-tail-close.png` and `preview-herd-limb-close.png`. The tail now visibly reaches the pelvis without the former open-air gap. A distinct transition remains at the tail root and the animal still has visibly segmented, low-poly limb/body forms. Limb close-up does not establish natural proportions or deformation quality. Do not mark the anatomy visually accepted.
2. **World and architecture:** inspected `preview-rock-close.png` and `preview-saloon-interior.png`. The sandstone silhouette and layered warm lighting are readable, and the saloon interior is present. However, the rock has a simple faceted silhouette and broad, relatively uniform material response; the interior is sparse and strongly geometric, with limited prop density and material variation. These are concrete remaining art gaps, not a claim that the scenes fail to load.
3. **Evidence and acceptance:** checked the workflow job steps, artifact names, run IDs and source regressions. CI proves the listed scripted checks and successful export on this exact PR head. It does not prove a polished final render, target-hardware performance, complete world coverage or independent AAA-level quality. The existing tail test checks exact ring boundary and tangent continuity; the visual transition still requires art review and a better close-up.

## Decision

Keep PR #18 open and unmerged pending a focused visual correction/acceptance of the pelvis-to-tail transition and limb proportions. Do not change the taper profile solely to hide the rendered seam: first isolate whether the remaining transition is caused by normals, material assignment, ring ordering or silhouette.

## Next implementation target

Inspect the body/tail material and normal handoff in the live triceratops assembly. Add a regression for the specific cause only after it is established. Then produce a fresh, fixed side-on close-up with the tail root occupying a larger fraction of the frame. Continue the wider material/geometry pass after this local anatomy gate.

AAA remains **not achieved**. A declared target GPU, reproducible frame-time/memory measurements, representative control scenes for all required world categories and independent whole-game visual evaluation are still missing.
