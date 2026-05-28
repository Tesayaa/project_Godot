extends Node3D

var camera: Camera3D
var player: MeshInstance3D
var move_speed := 6.0

func _ready() -> void:
	setup_input_map()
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

	player = MeshInstance3D.new()
	player.mesh = player_mesh
	player.position = Vector3(0.0, 1.0, 0.0)
	add_child(player)


func _process(delta: float) -> void:
	if player == null:
		return

	var move_direction := get_move_direction()
	if move_direction == Vector3.ZERO:
		return

	player.position += move_direction * move_speed * delta


func get_move_direction() -> Vector3:
	var input_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	return get_move_direction_from_input(input_vector)


func get_move_direction_from_input(input_vector: Vector2) -> Vector3:
	if input_vector == Vector2.ZERO:
		return Vector3.ZERO

	return Vector3(input_vector.x, 0.0, input_vector.y).normalized()


func setup_input_map() -> void:
	register_action("move_left", KEY_A, KEY_LEFT)
	register_action("move_right", KEY_D, KEY_RIGHT)
	register_action("move_up", KEY_W, KEY_UP)
	register_action("move_down", KEY_S, KEY_DOWN)


func register_action(action_name: StringName, primary_key: Key, secondary_key: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)

	add_key_binding(action_name, primary_key)
	add_key_binding(action_name, secondary_key)


func add_key_binding(action_name: StringName, keycode: Key) -> void:
	for event in InputMap.action_get_events(action_name):
		if event is InputEventKey and event.physical_keycode == keycode:
			return

	var key_event := InputEventKey.new()
	key_event.physical_keycode = keycode
	InputMap.action_add_event(action_name, key_event)
