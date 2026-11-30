extends CharacterBody3D

@export var default_size = Vector3(0.1, 2.6, 0.1)
@export var default_position = Vector3(0.05, 0, 0.05)
@export var movement_speed = 0.07
@export var rotation_speed = 0.5

@onready var selection_green = preload("res://selection_green.tres")
@onready var selection_red = preload("res://selection_red.tres")
@onready var default_mesh = preload("res://default_cursor.tres")

var grid_size = 0.1

var selected_object = null
var can_place = true
var moving = false
var rotating = false
var interacting_objects = null
var selection_size = default_size

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	select(null)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	# We create a local variable to store the input direction.
	handle_movement()

	if selected_object:
		can_place = true
		if len(selected_object.get_node("CollisionDetector").get_overlapping_bodies()) > 1:
			can_place = false
		
		handle_rotation()

	if not moving:
		handle_selection()
		
	set_color()

func get_direction():
	var direction = Vector3.ZERO

	if Input.is_action_pressed("right"):
		direction.x += 1
	if Input.is_action_pressed("left"):
		direction.x -= 1
	if Input.is_action_pressed("down"):
		direction.z += 1
	if Input.is_action_pressed("up"):
		direction.z -= 1
	
	return direction

func handle_movement():
	var direction = get_direction()	
	
	#Stop when moving into a wall, but keep sliding past it.
	if direction != Vector3.ZERO:
		if check_for_wall(Vector3(direction.x, 0, 0)):
			direction.x = 0
		
		if check_for_wall(Vector3(0, 0, direction.z)):
			direction.z = 0
		
		#Fixes trying to go into a block diagonally
		if check_for_wall(direction):
			direction = Vector3.ZERO
	
	if direction != Vector3.ZERO:
		move(direction)

func check_for_wall(direction):
	$RayCast3D.target_position = direction * grid_size
	$RayCast3D.force_raycast_update()
	return $RayCast3D.is_colliding()

func move(direction):
	if moving == false and rotating == false:
			moving = true
			var tween = create_tween()
			tween.tween_method( 
				set_cursor_position,
				position, 
				position + direction * grid_size, 
				movement_speed * sqrt(direction.dot(direction))
			)
			tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
			tween.tween_callback(stop_moving)

func stop_moving():
	moving = false
	
func set_cursor_position(pos):
	position = pos
	
	if selected_object:
		selected_object.position = pos

func set_color():
	if can_place:
		$Pivot/MeshInstance3D.material_override = selection_green
	else:
		$Pivot/MeshInstance3D.material_override = selection_red

func handle_rotation():
	if not moving:
		var rotation_direction = get_rotation_direction()
		
		if rotation_direction != 0:
			rotate_selected(rotation_direction)

func get_rotation_direction():
	var rotation_direction = 0
	
	if Input.is_action_pressed("rotate_right"):
		rotation_direction += 1
	if Input.is_action_pressed("rotate_left"):
		rotation_direction -= 1
	
	return rotation_direction

func rotate_selected(rotation_direction):
	if rotating == false:
		rotating = true
		
		var tween = create_tween()
		tween.tween_method(
			set_cursor_rotation_degrees, 
			$Pivot.rotation_degrees.y,
			$Pivot.rotation_degrees.y + rotation_direction * 90, 
			rotation_speed
		)
		#tween.tween_property(selected_object, "rotation_degrees", Vector3(0, rotation_degrees.y + rotation_direction * 90, 0), 0.1)
		#tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		tween.tween_callback(stop_rotating)

func set_cursor_rotation_degrees(rot_degrees):
	$Pivot.rotation_degrees.y = rot_degrees
	
	selected_object.rotation_degrees.y = rot_degrees

func stop_rotating():
	rotating = false

func handle_selection():
	interacting_objects = $Pivot/Area3D.get_overlapping_bodies()

	if Input.is_action_just_pressed("select"):
		if not selected_object:
			if interacting_objects:
				select(interacting_objects[0])
		else:
			if can_place:
				select(null)
		update_collision_size()

func select(object: StaticBody3D):
	if object:
		selected_object = object
		position = object.position
		$Pivot.rotation = object.rotation
		var source_mesh := object.get_node("MeshInstance3D") as MeshInstance3D
		source_mesh.position.y = 0.5
		$Pivot/MeshInstance3D.mesh = source_mesh.mesh
		$Pivot/MeshInstance3D.position.y = 0.6
		selection_size.x = object.size.x
		selection_size.z = object.size.z
	else:
		if selected_object:
			selected_object.get_node("MeshInstance3D").position.y = 0
			print(selected_object.calculate_score())
		selected_object = null
		position = (position - default_size * 0.5).snapped(Vector3.ONE * grid_size) + default_size * 0.5
		$Pivot.rotation = Vector3.ZERO
		$Pivot/MeshInstance3D.mesh = default_mesh
		$Pivot/MeshInstance3D.position.y = 0
		selection_size = default_size

func update_collision_size():
	$Pivot/Area3D/CollisionShape3D.shape.size = selection_size - Vector3(0.05, 0, 0.05)
