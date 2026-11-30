extends StaticBody3D

var grid_size = 0.1

# x and z size need to be BOTH EVEN or BOTH ODD
@export var size: Vector3
@export var mesh: Mesh

var checks = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MeshInstance3D.mesh = mesh
	$CollisionShape3D.shape.size = size
	$CollisionDetector/CollisionShape3D.shape.size = size - Vector3(0.5, 0, 0.5) * grid_size
	position = (position - size * 0.5).snapped(Vector3.ONE * grid_size) + size * 0.5

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#position = (position - size * 0.5).snapped(Vector3.ONE * grid_size) + size * 0.5

func calculate_score():
	var out = []
	for check in checks:
		var result = score_check(check["condition"], check["value"], check["message"])
		if result:
			out.append(result)
	return out

func score_check(condition: Callable, value, message):
	if condition.call():
		return {"value": value, "message": message}
