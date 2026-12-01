extends VBoxContainer

@export var object_name: String
@export var score_symbol: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ObjectNameContainer/NamePanel/MarginContainer/NameLabel.text = object_name
	$ObjectNameContainer/AspectRatioContainer/SymbolPanel/SymbolLabel.text = score_symbol


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
