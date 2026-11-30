extends "res://furniture_object.gd"

@export var free_space_width = 0.5
@export var door_detector_width = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if mesh:
		$MeshInstance3D.mesh = mesh
	else:
		$MeshInstance3D.mesh = BoxMesh.new()
		$MeshInstance3D.mesh.size = size
	$CollisionShape3D.shape.size = size
	$CollisionDetector/CollisionShape3D.shape.size = size - Vector3(0.5, 0, 0.5) * grid_size
	position = (position - size * 0.5).snapped(Vector3.ONE * grid_size) + size * 0.5
	$HeadboardWallDetector/CollisionShape3D.shape.size.z = size.z - 0.05
	$HeadboardWindowDetector/CollisionShape3D.shape.size.z = size.z - 0.05
	$FreeSpaceLeft.position.z = -(size.z + free_space_width) / 2
	$FreeSpaceRight.position.z = (size.z + free_space_width) / 2
	$FreeSpaceLeft/CollisionShape3D.shape.size.z = free_space_width - 0.05
	$DoorDetectorLeft.position.z = -(size.z + door_detector_width) / 2
	$DoorDetectorRight.position.z = (size.z + door_detector_width) / 2
	$DoorDetectorLeft/CollisionShape3D.shape.size.z = door_detector_width - 0.05
	$NightstandDetectorLeft.position.z = -(size.z + 0.2) / 2
	$NightstandDetectorRight.position.z = (size.z + 0.2) / 2
	$DoorDetectorFront.position.x = -(size.x + door_detector_width) / 2
	$DoorDetectorFront/CollisionShape3D.shape.size = Vector3(door_detector_width - 0.05, 1, size.z - 0.55)
	
	checks = [
		# Headboard support
		{
			"condition": func (): return not $HeadboardWallDetector.get_overlapping_bodies(),
			"value": -1000,
			"message": "Head not against wall"
		},
		{
			"condition": func (): return $HeadboardWindowDetector.get_overlapping_bodies(),
			"value": -200,
			"message": "Head against window"
		},
		
		# Free space next to bed for one person
		{
			"condition": func (): return size.z <= 1 and (not $FreeSpaceLeft.get_overlapping_bodies() or not $FreeSpaceRight.get_overlapping_bodies()),
			"value": 50,
			"message": "Side of the bed is free"
		},
		
		# Free space next to bed for two people
		{
			"condition": func (): return size.z > 1 and (not $FreeSpaceLeft.get_overlapping_bodies() and $FreeSpaceRight.get_overlapping_bodies()),
			"value": 20,
			"message": "Left side of the bed is free"
		},
		{
			"condition": func (): return size.z > 1 and ($FreeSpaceLeft.get_overlapping_bodies() and not $FreeSpaceRight.get_overlapping_bodies()),
			"value": 20,
			"message": "Right side of the bed is free"
		},
		{
			"condition": func (): return size.z > 1 and (not $FreeSpaceLeft.get_overlapping_bodies() and not $FreeSpaceRight.get_overlapping_bodies()),
			"value": 50,
			"message": "Both sides of the bed are free"
		},
		
		# Door
		{
			"condition": func (): return $DoorDetectorLeft.get_overlapping_bodies() if not $NightstandDetectorLeft.get_overlapping_bodies() else false,
			"value": -100,
			"message": "Bed next to the door"
		},
		{
			"condition": func (): return $DoorDetectorRight.get_overlapping_bodies() if not $NightstandDetectorRight.get_overlapping_bodies() else false,
			"value": -100,
			"message": "Bed next to the door"
		},
		{
			"condition": func (): return $DoorDetectorFront.get_overlapping_bodies(),
			"value": -200,
			"message": "Death position, feet pointing towards the door"
		},
	]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	#if $DoorDetectorLeft.get_overlapping_bodies() or $DoorDetectorRight.get_overlapping_bodies():
		#print("Next to a door")
		#score = score - 50
	#
	#if $DoorDetectorFront.get_overlapping_bodies():
		#print("Death position")
		#score = score - 100
	#
	#return score
