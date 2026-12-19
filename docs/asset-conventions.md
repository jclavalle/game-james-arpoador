# Asset conventions

- Graybox first, concept design in parallel. Adapt licensed rigged bases for recognizable characters before considering custom sculpting. Source/reference photos remain private.
- 1 Godot unit = 1 meter; exchange via glTF 2.0/GLB, verify scale and axes (gameplay forward -Z); prefer in-place movement animations. Check rig, collision, attachment point and animation import in the editor.
- Asset register: file, creator/source URL, license, redistribution terms, modifications and attribution. Do not commit restricted source models or photos.
- Use modest geometry/material counts, simple water and lighting, no fluid or fur simulation. Initial profiling heuristics only: 10–15k triangles for dog, 8–12k for human, roughly 100k visible triangles and fewer than 100 draw calls. Tune against real device data.
- Prefer small textures and reusable materials. Store large source files outside Git when licensing/storage requires; use Git LFS only if needed and allowed.
- Aim for 60 fps; stable 30 fps acceptable for prototype. Record device results before raising complexity.
