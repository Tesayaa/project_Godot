$ErrorActionPreference = "Stop"

$godotCommand = Get-Command godot4 -ErrorAction SilentlyContinue
if (-not $godotCommand) {
    $godotCommand = Get-Command godot -ErrorAction SilentlyContinue
}

if (-not $godotCommand) {
    Write-Error "Godot executable was not found. Install Godot 4 and make sure 'godot4' or 'godot' is available in PATH."
}

& $godotCommand.Source --headless --path $PSScriptRoot --script res://tests/test_main_scene.gd
exit $LASTEXITCODE
