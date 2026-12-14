extends VBoxContainer

@onready var label: Label = $Label
@onready var progress_bar: ProgressBar = $ProgressBar

@export var player: Player
@export var boxer: Boxer

signal knocked_out

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if player != null:
		knocked_out.connect(player.knocked_out)
		label.text = player.name
		progress_bar.max_value = player.health
		progress_bar.value = player.health
		player.player_hit.connect(update_health)
	elif boxer != null:
		knocked_out.connect(boxer.knocked_out)
		label.text = boxer.name
		progress_bar.max_value = boxer.health
		progress_bar.value = boxer.health
		boxer.boxer_hit.connect(update_health)


func update_health(_ignore: Object):
	if player != null:
		progress_bar.value = player.health if player.health > 0 else 0
	elif boxer != null:
		progress_bar.value = boxer.health if boxer.health > 0 else 0
	
	if progress_bar.value <= 0:
		progress_bar.value = 0
		knocked_out.emit()
