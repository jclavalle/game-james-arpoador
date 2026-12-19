# Development guidance

This project is a first-game learning project, not a request to automate the entire game.

- Use standard Godot 4.8 and statically typed GDScript. Verify the exact installed stable build and matching export templates before implementation. Consult official version-specific Godot docs: https://docs.godotengine.org/en/4.8/ (stable fallback: https://docs.godotengine.org/en/stable/). Never use obsolete Godot 3 APIs; verify API names before writing.
- Explain the concept, scene/node design and planned script before implementing. Let the learner construct and inspect scenes in the editor. Make small changes, one milestone at a time. Do not modify gameplay without agreement.
- One shared offline project, iPhone first, Android later. Use named InputMap actions, shared engine APIs and portrait-safe UI; no runtime AI, backend, ads, or unnecessary dependencies.
- RoundController owns phase, time, carry flag and result; keep state local. Script ball motion; recreate scene on retry; use engine pause. Preserve pet-then-drop reward and timer precedence.
- Before final art, verify graybox play and device export. Keep original fetch mechanic until measured play warrants an approved change.
- Report exactly what was run and what remains untested. Prefer physical phone manual checks, then small timer/win-rule tests. Record commit and learning notes after each milestone.
- Do not commit private photos, credentials, signing assets, caches, generated builds or unlicensed third-party assets. Record source and license for each imported asset.
