# Polar Rift Prototype

Polar Rift Prototype is a small 3D prototype built with Godot 4. The project currently contains a basic scene with an orthographic camera, lighting, ground, and a controllable player placeholder.

## Screenshots / GIF

UI screenshots are not added yet. They will be included as the prototype grows.

## Tech Stack

- Godot 4.2
- GDScript
- PowerShell for local test execution

## Project Status

Current status: early prototype with basic player movement.

## Run

1. Clone the repository:

```bash
git clone https://github.com/Tesayaa/project_Godot.git
cd project_Godot
```

2. Open the project in Godot 4.2 or newer.

3. Run the main scene from the editor, or start it from the command line:

```bash
godot4 --path .
```

If your Godot executable is named `godot`, use that command instead.

Controls:

- `W`, `A`, `S`, `D`
- Arrow keys

## Tests

Run tests with one command:

```bat
.\run_tests.bat
```

The test launcher runs `run_tests.ps1` with a local execution policy bypass and looks for `godot4` first and then `godot`.
