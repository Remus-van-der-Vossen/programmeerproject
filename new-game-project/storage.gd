extends "res://furniture_object.gd"

@export var free_space_depth: float
var storage_size

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if mesh:
		$MeshInstance3D.mesh = mesh
	else:
		$MeshInstance3D.mesh.size = size
	$CollisionShape3D.shape.size = size
	$CollisionDetector/CollisionShape3D.shape.size = size - Vector3(0.5, 0, 0.5) * grid_size
	snap()
	$FreeSpace.position.x = size.x - 0.05
	$FreeSpace/CollisionShape3D.shape.size = Vector3(max(free_space_depth - 0.05, 0), size.y, size.z - 0.05)
	$FreeSpace/MeshInstance3D.mesh.size = Vector3(free_space_depth, size.y, size.z)
	
	storage_size = int(round(size.x * size.y * size.z * 1000))
	checks = [
		#{
			#"condition": func (): return $FreeSpace.get_overlapping_bodies(),
			#"value": -storage_size,
			#"message": "Can't open storage"
		#},
		{
			"condition": func (): return not $FreeSpace.get_overlapping_bodies(),
			"value": storage_size,
			"message": "Can open storage"
		}
	]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
