extends HBoxContainer

@export var message: String
@export var score_symbol: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MessagePanel/MarginContainer/MessageLabel.text = message
	$MarginContainer/AspectRatioContainer/SymbolPanel/SymbolLabel.text = score_symbol


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
