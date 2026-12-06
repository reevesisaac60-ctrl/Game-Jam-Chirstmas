extends CharacterBody2D
class_name Player

@export_category("Movement")
@export var MovementSpeed : float = 120.0
@export var Acceleration : float = 800.0
@export var Friction : float = 1000.0

@export_category("Health")
@export var MaxHealth : float = 100.0

var Health : float = 100.01
var MovementVelocity : Vector2 = Vector2.ZERO # // Setting A Vector 2 Direction For Velocity And Setting It To Zero \\ #

func _ready() -> void:
	Health = MaxHealth

func _physics_process(Delta: float) -> void:
	HandleMovement(Delta)

func HandleMovement(Delta) -> void:
	var Direction = Input.get_vector("MoveLeft", "MoveRight", "MoveUp", "MoveDown")
	
	if Direction != Vector2.ZERO:
		MovementVelocity = MovementVelocity.move_toward(Direction * MovementSpeed, Acceleration * Delta)
	else:
		# // Slow Down When No Input Is Being Pressed \\ #
		MovementVelocity = MovementVelocity.move_toward(Vector2.ZERO, Friction * Delta)
	
	velocity = MovementVelocity
	move_and_slide()
