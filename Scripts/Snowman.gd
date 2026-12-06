extends CharacterBody2D
class_name Snowman

@export_category("Movement")
@export var MovementSpeed : float = 120.0
@export var Acceleration : float = 800.0
@export var Friction : float = 1000.0

@export_category("Health")
@export var MaxHealth : float = 100.0

var Health := 100.0
@export var Target : CharacterBody2D

var TargetDirection : Vector2
var MovementVelocity : Vector2 = Vector2.ZERO

func _ready() -> void:
	Health = MaxHealth
	
func _physics_process(Delta) -> void:
	if not Target:
		return
	if not Target.is_in_group("Player"):
		Target = null
		return
	TargetDirection = global_position.direction_to(Target.global_position)
	print(TargetDirection)
	HandleMovement(Delta)
	
func HandleMovement(Delta) -> void:
	var Direction : Vector2 = TargetDirection
	
	if Direction != Vector2.ZERO:
		MovementVelocity = MovementVelocity.move_toward(Direction * MovementSpeed, Acceleration * Delta)
	else:
		MovementVelocity = MovementVelocity.move_toward(Vector2.ZERO, Friction * Delta)
	
	velocity = MovementVelocity
	move_and_slide()
