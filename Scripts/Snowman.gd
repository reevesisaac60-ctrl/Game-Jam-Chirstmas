extends CharacterBody2D
class_name Snowman

signal EnemyKilled
# Defining stats
@export_category("Movement")
@export var MovementSpeed : float = 40.0
@export var Acceleration : float = 800.0
@export var Friction : float = 1000.0

@export_category("Health")
@export var MaxHealth : float = 100.0

@export_category("AttackStats")
@export var Damage : float = 10.0
@export var AttackCooldown : float = 0.5

var Health := 100.0
var Target : CharacterBody2D
var Attacking : bool = false

var TargetDirection : Vector2 = Vector2.ZERO
var MovementVelocity : Vector2 = Vector2.ZERO

var IsTargetInAttackArea : bool = false

func _ready() -> void:
	Health = MaxHealth
	FindPlayer()

func _physics_process(Delta) -> void:
	if not is_instance_valid(Target):
		FindPlayer()
	
	if Target:
		TargetDirection = global_position.direction_to(Target.global_position)
	HandleMovement(Delta)
	HandleAttacking(Delta)

# Establish a node to refer to player
func FindPlayer() -> void:
	var PlayerNode := get_tree().get_first_node_in_group("Player")
	
	if PlayerNode is CharacterBody2D:
		Target = PlayerNode
	else:
		Target = null

func HandleMovement(Delta) -> void:
	var Direction : Vector2 = TargetDirection
	
	if Direction != Vector2.ZERO:
		MovementVelocity = MovementVelocity.move_toward(Direction * MovementSpeed, Acceleration * Delta)
	else:
		MovementVelocity = MovementVelocity.move_toward(Vector2.ZERO, Friction * Delta)
	
	velocity = MovementVelocity
	move_and_slide()

# Removes DamageToTake from Health 
func TakeDamage(DamageToTake : float) -> void:
	Health -= DamageToTake
	print(Health)
	if Health <= 0.0:
		Die()
	else:
		return

# Attacks when Target (player) is in range
func HandleAttacking(_Delta : float) -> void:
	if IsTargetInAttackArea and not Attacking:
		Attacking = true
		Attack(Target)

func Attack(Body) -> void:
	Body.TakeDamage(Damage)
	var Cooldown = get_tree().create_timer(AttackCooldown) 
	await Cooldown.timeout
	Attacking = false
	
func _on_attack_area_body_entered(body) -> void:
	if body.is_in_group("Player"):
		IsTargetInAttackArea = true
		

func _on_attack_area_body_exited(body) -> void:
	if body.is_in_group("Player"):
		IsTargetInAttackArea = false

func Die() -> void:
	EnemyKilled.emit()
	queue_free()
