extends VBoxContainer

@export var cursor: Node
@export var furniture_container: Node

var object_score_container_scene = preload("res://object_score_container.tscn")
var score_message_container_scene = preload("res://message_container.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	#$HBoxContainer/TestPanel/Label.text = ""
	#for object in furniture_container.get_children():
		#$HBoxContainer/TestPanel/Label.text += ("\n" + object.get_name() + "\n")
		#for list_item in object.score_messages:
			#$HBoxContainer/TestPanel/Label.text += (str(list_item) + "\n")


func _on_furniture_container_score_updated() -> void:
	var children = get_children()
	for child in children:
		child.free()
	
	for object in furniture_container.get_children():
		var score_container = object_score_container_scene.instantiate()
		score_container.object_name = object.name
		score_container.score_symbol = "⚠️" if object.total_score < 0 else ("✅" if object.total_score > 0 else "😐")
		add_child(score_container)
		
		var message_list_container = score_container.get_node("MessageList")
		
		for score_message in object.score_messages:
			var message_container = score_message_container_scene.instantiate()
			message_container.message = score_message["message"]
			message_container.score_symbol = "⚠️" if score_message["value"] < 0 else ("✅" if score_message["value"] > 0 else "😐")
			message_list_container.add_child(message_container)
