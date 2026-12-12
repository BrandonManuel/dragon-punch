extends VBoxContainer

@onready var label: Label = $Label
@onready var progress_bar: ProgressBar = $ProgressBar

@export var player: Player
@export var boxer: Boxer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	if player != null:
		label.text = player.name
		progress_bar.max_value = player.health
		progress_bar.value = player.health
	elif boxer != null:
		label.text = boxer.name
		progress_bar.max_value = boxer.health
		progress_bar.value = boxer.health

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player != null:
		progress_bar.value = player.health
	elif boxer != null:
		progress_bar.value = boxer.health
