# Bartender: The Right Mix (Godot Remake)

A work-in-progress Godot remake of the Flash game *Bartender: The Right Mix*. The project rebuilds the game's drink-mixing gameplay as a 2D Godot 4.7 project, starting with reusable cocktail-making components.

## Current Status

The repository currently contains the foundational scene components rather than a complete game:

- `Arm.tscn` / `arm.gd` — a stretchy bartender arm that reaches for a bottle, carries it to the pour position, tilts it, and returns.
- `Bottle.tscn` / `bottle.gd` — a selectable bottle button that reports the chosen drink.
- `Main.tscn` — a placeholder scene.

Mixing rules, recipes, scoring, and full game flow are not implemented yet.

## Requirements

- [Godot 4.7](https://godotengine.org/) (Forward Plus renderer, Jolt Physics)
- [Git LFS](https://git-lfs.com/) (for 2D texture assets)

## Getting Started

Clone the repository, initialize Git LFS, and open `project.godot` in Godot, or launch the editor from a terminal:

```bash
git lfs install
git lfs pull
godot --path . --editor
```

No main scene is configured yet. Run a specific scene with:

```bash
godot --path . Main.tscn
```

Replace `Main.tscn` with `Arm.tscn` or `Bottle.tscn` to test an individual component. To refresh imports and check for script/scene errors headlessly:

```bash
godot --path . --headless --editor --quit
```

## Project Structure

```text
.
├── project.godot       # Godot project configuration
├── arm.gd / Arm.tscn   # Bartender arm component
├── bottle.gd / Bottle.tscn # Selectable bottle component
├── Main.tscn           # Placeholder scene
└── icon.svg            # Project icon
```

Godot-generated `.uid` and `.import` files should stay beside the resources they reference. The `.godot/` cache is ignored by Git.

## Development

- Scripting language: GDScript (tabs, UTF-8, LF line endings).
- Naming: `snake_case` for files and functions; `PascalCase` for scene files and class names.
- Testing: no automated suite yet. Verify changes by running the affected scenes and performing the headless import check.
- Textures: raster images (`*.png`, `*.jpg`, `*.jpeg`, `*.webp`) are stored in Git LFS via `.gitattributes`; SVG and Godot `.import`/`.uid` metadata stay in regular Git.
- Local agent files (`AGENTS.md`, `.deepcode*`) are intentionally gitignored.

## License

No license has been specified for this project yet. *Bartender: The Right Mix* and its original assets remain the property of their respective owners.
