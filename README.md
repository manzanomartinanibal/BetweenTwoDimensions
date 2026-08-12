# Between Two Dimensions

![gameplay](docs/gameplay.gif)

🎮 [Play on itch.io](https://anibalmm.itch.io/) · Built with Godot 4

Puzzle/platformer where the player switches between a persistent 3D isometric world and four 2D scenes, one per camera direction (north, south, east, west). Interactive objects — keys, doors — stay synced across both dimensions no matter how many times a scene is created or destroyed.

## Technical Highlights

- **Cross-dimension state sync**: interactive objects (keys, doors) share state between the persistent 3D world and the dynamically instanced 2D scenes through a centralized `ObjectProperties` autoload, using Godot signals as the notification layer.
- **Pull + push sync**: every interactable object pulls its current state on `_ready()` (covering scenes that get destroyed and recreated) and also reacts live to signals from the autoload (covering objects that persist across the transition).
- **Composition over inheritance**: shared sync logic between the 2D and 3D representation of the same object is extracted into `InteractableObject`, a plain `RefCounted` component — since `Node2D` and `Node3D` don't share a usable common ancestor for this kind of scripted behavior.
- **Direct signals for in-scene relationships**: when two related objects (e.g. a key and its door) coexist in the same live scene, they connect directly via Godot signals instead of going through the global state store, keeping the coupling local and explicit.
- **Decoupled level/dimension management**: the manager responsible for switching between the 3D world and the four 2D scenes has zero knowledge of gameplay rules — it only handles camera direction and scene instancing.

## Project Structure

```
scripts/
├── ObjectProperties.gd          # Autoload: centralized state store + change signal
├── state_object.gd              # InteractableObject: shared sync component (composition)
├── level_state.gd                # Per-level state handling
├── level_and_state_manager.gd    # Coordinates level loading with state sync
└── game_state.gd                 # Global game state (progress, etc.)

scenes/
├── character/
│   ├── player2D.gd / player2D.tscn
│   └── player_3D.gd / player3D.tscn
├── components/
│   └── rotable_camera.gd         # Camera direction control (N/S/E/W)
├── elements/                     # Interactable objects, 2D + 3D pairs
│   ├── key.gd / key.tscn
│   ├── key_2d.gd / key2d.tscn
│   ├── door.gd / door.tscn
│   └── door_2d.gd / door_2d.tscn
├── levels/
│   ├── level_structure.gd        # Base structure shared by all levels
│   ├── level3d_manager.gd        # Manages the persistent 3D world
│   ├── level2d_manager.gd        # Instances/destroys the 4 directional 2D scenes
│   └── level1/
│       ├── level_2d_1_north.tscn
│       ├── level_2d_1_south.tscn
│       ├── level_2d_1_east.tscn
│       └── level_2d_1_west.tscn
├── game_scene/
│   └── levels/level.gd           # Level-level lifecycle hooks
├── menus/                        # Main menu, level select, options
└── windows/                      # Pause menu, win/lose windows

resources/
├── shaders/                      # Dimension-transition shader, outline, wobble, etc.
├── mesh_library/
└── themes/

assets/                           # Sprites, models, music, SFX (see ATTRIBUTION.md)
```

## Controls

| Action | Input |
|---|---|
| Move | Arrow keys / WASD |
| Jump | Space |
| Rotate camera (switch 2D direction) | Q / E |
| Switch Dimensions | Ctrl |
Controls can be rebinded if wanted

## Running from Source

1. Clone the repo
2. Open the project folder with Godot 4.x
3. Run the `opening.tscn` scene (or set it as the main scene)

## Status

Currently in active development — first level playable, more puzzle mechanics and levels planned.

## Credits

Third-party assets, fonts, and audio are credited in [ATTRIBUTION.md](ATTRIBUTION.md).

## License

PolyForm Noncommercial License 1.0.0 — see [LICENSE.txt](LICENSE.txt).
