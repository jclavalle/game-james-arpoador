# Project notes

## Confirmed product decisions

- Original 3D game inspired by Arpoador, Rio de Janeiro.
- Third-person follow camera; portrait mobile interface.
- James is the playable character; human NPC throws the ball.
- Manual movement, jumping, and swimming. Timer starts when James enters the water.
- Automatic pickup; return beside the NPC; petting followed by ball drop.
- Three difficulty levels vary throw distance.
- iOS first; Android follows after iPhone feedback and fixes.

## Technical guardrails

- Shared game code and assets, platform-specific export configuration.
- Offline single-player; no backend, runtime AI, or unnecessary dependencies.
- Prove camera, movement, and round mechanics using placeholders before investing in final 3D assets.
- Keep private photos, credentials, signing files and local build artifacts out of Git.
- Final engine configuration, balancing values, and milestone estimates are subject to independent review.

## Next step

Reconcile review feedback before implementing the first scene. The first development checkpoint is a minimal portrait 3D scene running in the Godot editor and, if toolchain and signing are ready, on an iPhone.
