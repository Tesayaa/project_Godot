extends SceneTree


func _initialize() -> void:
	var main := load("res://scripts/main.gd").new()

	main.setup_scene()

	_assert(main.camera != null, "Camera should be created")
	_assert(main.camera.current, "Camera should be active")
	_assert(main.camera.projection == Camera3D.PROJECTION_ORTHOGONAL, "Camera projection should stay orthographic")
	_assert(main.camera.size == 18.0, "Camera size should stay deterministic")
	_assert(main.get_child_count() == 4, "Scene should contain camera, light, ground, and player")

	var ground := main.get_child(2)
	_assert(ground is MeshInstance3D, "Ground should be a mesh instance")
	_assert(ground.position == Vector3(0.0, -0.25, 0.0), "Ground position should match the prototype layout")

	var player := main.get_child(3)
	_assert(player is MeshInstance3D, "Player placeholder should be a mesh instance")
	_assert(player.position == Vector3(0.0, 1.0, 0.0), "Player position should match the prototype layout")

	quit(0)


func _assert(condition: bool, message: String) -> void:
	if condition:
		return

	push_error(message)
	quit(1)
