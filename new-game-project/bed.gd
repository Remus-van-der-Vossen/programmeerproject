extends "res://furniture_object.gd"

@export var free_space_width = 0.5
@export var door_detector_width = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MeshInstance3D.mesh = mesh
	$CollisionShape3D.shape.size = size
	$CollisionDetector/CollisionShape3D.shape.size = size - Vector3(0.5, 0, 0.5) * grid_size
	position = (position - size * 0.5).snapped(Vector3.ONE * grid_size) + size * 0.5
	$HeadboardWallDetector/CollisionShape3D.shape.size.z = size.z - 0.05
	$HeadboardWindowDetector/CollisionShape3D.shape.size.z = size.z - 0.05
	 # Replace with function body.
	$FreeSpaceLeft.position.z = -(size.z + free_space_width) / 2
	$FreeSpaceRight.position.z = (size.z + free_space_width) / 2
	$FreeSpaceLeft/CollisionShape3D.shape.size.z = free_space_width - 0.05
	$DoorDetectorLeft.position.z = -(size.z + door_detector_width) / 2
	$DoorDetectorRight.position.z = (size.z + door_detector_width) / 2
	$DoorDetectorLeft/CollisionShape3D.shape.size.z = door_detector_width - 0.05
	$DoorDetectorFront.position.x = -(size.x + door_detector_width) / 2
	$DoorDetectorFront/CollisionShape3D.shape.size = Vector3(door_detector_width - 0.05, 1, size.z - 0.55)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func calculate_score():
	var score = 0
	
	if not $HeadboardWallDetector.get_overlapping_bodies():
		print("head not against wall")
		score = score - 1000
		
	if $HeadboardWindowDetector.get_overlapping_areas():
		print("head against window")
		score = score - 100
	
	# One person bed
	if size.z <= 1:
		if not $FreeSpaceLeft.get_overlapping_bodies() or not $FreeSpaceRight.get_overlapping_bodies():
			print("at least one side is free")
			score = score + 40
	# Two person bed
	else:
		if not $FreeSpaceLeft.get_overlapping_bodies():
			print("left side is free")
			score = score + 20
		if not $FreeSpaceRight.get_overlapping_bodies():
			print("right side is free")
			score = score + 20
	
	if $DoorDetectorLeft.get_overlapping_bodies() or $DoorDetectorRight.get_overlapping_bodies():
		print("Next to a door")
		score = score - 50
	
	if $DoorDetectorFront.get_overlapping_bodies():
		print("Death position")
		score = score - 100
	
	return score
