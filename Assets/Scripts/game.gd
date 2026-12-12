extends Node2D

@onready var player: Player = $Player
@onready var bob: Boxer = $Bob
@onready var background_music_player: AudioStreamPlayer = $BackgroundMusicPlayer
@onready var sound_effect_player: AudioStreamPlayer = $SoundEffectPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bob.punch.connect(player.is_hit)
	player.blocked.connect(bob.was_blocked)
	player.dodge.connect(bob.was_dodged)
	background_music_player.play()
	
	player.player_hit.connect(play_sound_effect)
	player.player_blocked.connect(play_sound_effect)
	bob.boxer_hit.connect(play_sound_effect)
	bob.boxer_blocked.connect(play_sound_effect)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func play_sound_effect(sound: AudioStream) -> void:
	sound_effect_player.stream = sound
	sound_effect_player.play()
