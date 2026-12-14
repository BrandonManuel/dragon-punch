class_name Boxer

extends AnimatedSprite2D

@onready var idle_timer: Timer = $IdleTimer
@onready var was_dodged_timer: Timer = $WasDodgedTimer
@onready var hit_stun_timer: Timer = $HitStunTimer
@onready var blocked_timer: Timer = $BlockedTimer
@onready var attack_timer: Timer = $AttackTimer

@export var idle_min_timer: float
@export var idle_max_timer: float

@export var attack_min_timer: float
@export var attack_max_timer: float

@export var was_dodged_wait_time: float

@export var hit_stun_time: float

@export var boxer_hit_sound: AudioStream
@export var boxer_blocked_sound: AudioStream

@export var health: float = 200.0
@export var boxer_damage: float = 10.0

# properties
var hud_name: String
var starting_position: Vector2

# tween
var position_tween: Tween

# states
var is_vulnerable: bool = true
var can_attack: bool = true
var missed: bool = false
var blocked: bool = false

# signals
signal punch
signal boxer_hit
signal boxer_blocked

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	starting_position = position
	idle_timer.timeout.connect(idle)
	hit_stun_timer.timeout.connect(reset)
	was_dodged_timer.timeout.connect(reset_dodged_flag)
	blocked_timer.timeout.connect(reset_blocked_flag)
	
	animation_finished.connect(idle_wait)
	
	idle()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if blocked:
		return
		
	if missed and is_vulnerable and animation.contains('punch') and is_playing(): 
		pause()
		was_dodged_timer.start(was_dodged_wait_time)


func idle() -> void:
	if not is_playing() and not missed:
		play('idle')

func idle_wait() -> void:
	var wait_time := 0.0
	if animation.contains('hit') or animation.contains('punch') or animation.contains('block'):
		if hit_stun_timer.time_left:
			return
			
		reset()
		idle()
		idle_timer.start(wait_time)
		return
		
	wait_time = randf_range(idle_min_timer, idle_max_timer)
	idle_timer.start(wait_time)

func reset() -> void:
	flip_h = false
	missed = false
	position_tween = create_tween()
	position_tween.tween_property(self, "position", starting_position, .05)
	
	if animation == 'hit_stun' or not is_playing() and animation != 'idle':
		pause()
		idle()

func was_dodged() -> void:
	missed = true
	can_attack = false
	attack_timer.paused = true
	
func was_blocked(blocked_time: float) -> void:
	blocked = true
	can_attack = false
	attack_timer.paused = true
	pause()
	blocked_timer.start(blocked_time)
	
func reset_dodged_flag() -> void:
	missed = false
	can_attack = true
	play()
	
func reset_blocked_flag() -> void:
	blocked = false
	can_attack = true
	reset()
	
func knocked_out() -> void:
	print(self, ' is knocked out')

func _on_animation_finished() -> void:
	flip_h = false
