extends CharacterBody2D  #tutoriel by MostlyMadProductions on YouTube

@onready var CoyoteTimer: Timer = $CoyoteTimer
@onready var JumpBufferTimer: Timer = $JumpBufferTimer

				  #variables
var coyote_time_activated = false
var end = false
@export_group("player stats")
@export var jump_height = -430.0
@export var gravity = 12.0
@export var max_gravity = 15.5
@export var max_speed = 280.0
@export var acceleration = 28.0
@export var friction = 10.0
@onready var checkpoint_manager = get_tree().get_first_node_in_group("checkpoint_manager")
var player

func _ready() -> void:
	$CPUParticles2D.emitting = false
	$DeathScreen.hide()
	$pause.hide()
	player = get_parent().get_node("player")
	checkpoint_manager = get_parent().get_node("checkpointManager")
var dead = false
	


			#horizantal(x) movement


func _physics_process(delta: float) -> void:
	var x_input = Input.get_action_strength("right") - Input.get_action_strength("left")
	var velocity_weight = delta * (acceleration if x_input else friction) / 3
	velocity.x = lerp(velocity.x, x_input * max_speed, velocity_weight)    #lerp(From:, To:, weight:)
	
	if dead == true:
		trigger_death()
	
	if Input.is_action_just_pressed("reset"):
		dead = false
		player.position = checkpoint_manager.last_location
		$DeathScreen.hide()
		$CPUParticles2D.emitting = false
		jump_height = -500.0
		max_speed = 800.0
		
		
			#vertical(y) movement
	if is_on_floor():
		coyote_time_activated = false
		gravity = lerp(gravity, 12.0, 12.0 * delta)
		if Input.is_action_just_pressed("up"):
			velocity.y = jump_height
	else:
		if CoyoteTimer.is_stopped() and !coyote_time_activated:
			CoyoteTimer.start()     #coyote time ı başlatır
			coyote_time_activated = true
		
		if Input.is_action_just_released("up") or is_on_ceiling():
			velocity.y *= 0.5
		
		gravity = lerp(gravity, max_gravity, 12.0 * delta)

	if Input.is_action_just_released("up"):
		if JumpBufferTimer.is_stopped():
				JumpBufferTimer.start()
				
	if !JumpBufferTimer.is_stopped() and (!CoyoteTimer.is_stopped() or is_on_floor()):
			JumpBufferTimer.stop()
			CoyoteTimer.stop()
			coyote_time_activated = true
	
	velocity.y += gravity
	move_and_slide()
	
	if Input.is_action_just_pressed("esc"):
		$pause.show()
		get_tree().paused = true

func trigger_death():
	$CPUParticles2D.emitting = true
	#player.position = checkpoint_manager.last_location
	if dead == true:
		max_speed = 0
		jump_height = 0.0


func _on_resume_pressed():
	if $pause.visible == true:
		get_tree().paused = false
		$pause.hide()
		print(end)
