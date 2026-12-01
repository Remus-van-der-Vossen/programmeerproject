extends Node3D

var total_score = 0
var object_queue = []

signal score_updated

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	object_queue = [
		{
			"condition": func (): return true,
			"object_name": "bed",
			"object_path": "res://level1/bed_140.tscn"
		},
		{
			"condition": func (): return get_node("bed").total_score >= -50,
			"object_name": "nightstand1",
			"object_path": "res://level1/nightstand.tscn"
		},
		{
			"condition": func (): return get_node("bed").total_score >= 50,
			"object_name": "nightstand2",
			"object_path": "res://level1/nightstand.tscn"
		},
	]
	process_object_queue()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func update_all_scores():
	total_score = 0
	for item in get_children():
		item.update_score()
		total_score += item.total_score
	score_updated.emit()

func _on_request_score_update() -> void:
	update_all_scores()

func _on_cursor_placed_object() -> void:
	update_all_scores()
	process_object_queue()
	
func process_object_queue():
	if object_queue:
		var next_object = object_queue[0]
		if next_object["condition"].call():
			add_object(next_object["object_name"], next_object["object_path"])
			object_queue.pop_front()
	
func add_object(object_name, path):
	var cursor = get_parent().get_node("Cursor")
	assert(not cursor.selected_object)
	
	var scene = load(path)
	var object = scene.instantiate()
	object.set_name(object_name)
	add_child(object)
	
	object.snap()
	await Engine.get_main_loop().process_frame
	cursor.select(object)
