extends VBoxContainer

@export var cursor: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$HBoxContainer/TestPanel/Label.text = ""
	
	if cursor.selected_object:
		for list_item in cursor.selected_object.score_messages:
			$HBoxContainer/TestPanel/Label.text += (str(list_item) + "\n")
