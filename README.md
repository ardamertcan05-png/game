# Godot 4 – 3D Movement Starter

A small, readable third-person-style 3D movement starter with testable movement math.

## Included
- WASD movement relative to the character's facing direction
- Walk and sprint
- Jump and gravity
- Ground/air acceleration
- `CharacterBody3D` collision handling through `move_and_slide()`
- Six GUT unit tests for the pure movement helper functions

## Project setup
1. Open this folder in Godot 4.x.
2. Add a suitable `Shape3D` resource to the `CollisionShape3D` in `scenes/player.tscn`.
3. Add a floor and a camera to a test level, then instance the Player scene.
4. The included `project.godot` defines WASD, Space, and Shift input actions.

## Running the tests
The tests use **GUT (Godot Unit Test)** and are not bundled into this ZIP.
1. Install the GUT addon compatible with your Godot 4 version from its official repository.
2. Put the addon in `addons/gut/`.
3. Enable the GUT plugin in Project Settings → Plugins.
4. Run `tests/test_player_movement_math.gd` from the GUT panel.

## Notes
- This is a starter controller, not a complete game-ready character system.
- The player scene intentionally leaves the collision shape resource unset; choose a capsule or another shape that matches your character.
- The tests have been authored for GUT but require the addon to execute.
- No animation controller, camera rig, networking, or interaction system is included yet.
