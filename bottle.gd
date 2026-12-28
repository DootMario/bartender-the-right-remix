extends TextureButton

signal selected(name: String)

@export var drink: String = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	toggle_mode=true
	toggled.connect(_on_toggled)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_toggled(pressed: bool) -> void:
	if pressed:
		selected.emit(drink)
	
