extends Node3D

var camera: Camera3D

func _ready() -> void:
	setup_scene()


func setup_scene() -> void:
	camera = Camera3D.new()
	camera.current = true
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 18.0
	camera.position = Vector3(18.0, 20.0, 18.0)
	camera.rotation_degrees = Vector3(-42.0, 45.0, 0.0)
	add_child(camera)

	var light := DirectionalLight3D.new()
	light.light_energy = 2.2
	light.rotation_degrees = Vector3(-40.0, 25.0, 0.0)
	add_child(light)

	var ground_mesh := BoxMesh.new()
	ground_mesh.size = Vector3(26.0, 0.5, 26.0)

	var ground := MeshInstance3D.new()
	ground.mesh = ground_mesh
	ground.position = Vector3(0.0, -0.25, 0.0)
	add_child(ground)

	var player_mesh := CapsuleMesh.new()
	player_mesh.radius = 0.55
	player_mesh.mid_height = 1.0

	var player := MeshInstance3D.new()
	player.mesh = player_mesh
	player.position = Vector3(0.0, 1.0, 0.0)
	add_child(player)
