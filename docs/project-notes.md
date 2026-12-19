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
- Godot 4.8 standard + typed GDScript selected; verify exact build/export templates and native deployment. Use Mobile renderer provisionally. Balancing and performance remain subject to device testing.

## Next step

Independent review accepted. First checkpoint: a minimal portrait cube in Godot and on a physical iPhone. No gameplay yet.

## Implementation decisions

- Five round phases: ready, throwing, playing, celebrating, result. Timer starts once at water entry, stops at valid return with ball, and expiry wins ties. Retry recreates the game scene; pause uses the engine pause mechanism.
- Scripted ball arc and floating, proximity pickup and attachment. Fixed markers for climb, approach, pet and drop; animation timeout fallback.
- Mandatory off-screen ball and return indicators. Test five sample rounds before final difficulty tuning; keep the simple gameplay unless testing warrants a separately approved mechanic.
- Adapt licensed rigged bases into recognizable semi-realistic characters; original high-detail modeling is optional later. Document licenses before adding assets.
- Learning sequence: setup, hands-on Godot fundamentals, graybox movement/camera, jump/swim/fetch, timer/difficulty/retry, reward/feedback, environment, characters, QA; Android follows.
