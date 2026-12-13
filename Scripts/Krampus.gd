extends CharacterBody2D
class_name Krampus

signal EnemyKilled(MoneyReward, HonourReward)
signal HealthChanged(CurrentHealth, MaxHealthValue)

@export_category("Movement")
@export var MovementSpeed : float = 45.0
@export var Acceleration : float = 600.0
@export var Friction : float = 900.0

@export_category("Health")
@export var MaxHealth : float = 2000.0

@export_category("AttackStats")
@export var Damage : float = 30.0
@export var AttackCooldown : float = 1.2
@export var ThrowCooldown : float = 1.8
@export var ThrowRange : float = 280.0
@export var PreferredDistance : float = 160.0

@export_category("DropRewards")
@export var MoneyDropped : float = 500.0
@export var HonourDropped : float = 15.0

@export var ProjectileScene : PackedScene
@export var ScaleMultiplier : float = 2.5

var MaxHealthMultAssigned : bool
var MaxHealthMult : float = 1.00
var Health : float = 2000.0
var Target : CharacterBody2D
var IsDead : bool = false
var AttackTimer : float = 0.0
var ThrowTimer : float = 0.0
var IsTargetInAttackArea : bool = false
var TargetDirection : Vector2 = Vector2.ZERO
var MovementVelocity : Vector2 = Vector2.ZERO
var WanderTimer : float = 0.0
var WanderDirection : Vector2 = Vector2.ZERO

var PlayerNode : CharacterBody2D
var PlayerFound : bool


func _ready() -> void:
	scale = Vector2(ScaleMultiplier, ScaleMultiplier)
	Health = MaxHealth
	add_to_group("Enemies")
	add_to_group("Boss")
	FindPlayer()
	HealthChanged.emit(Health, MaxHealth)
	while not MaxHealthMultAssigned:
		if PlayerFound:
			PlayerNode.SchnappsCountChanged.connect(CalculateBossMaxHealth)
	Health = MaxHealth * MaxHealthMult

func _physics_process(Delta : float) -> void:
	if IsDead:
		return
	if not is_instance_valid(Target):
		FindPlayer()
	if Target:
		TargetDirection = global_position.direction_to(Target.global_position)
	HandleMovement(Delta)
	HandleAttacking(Delta)
	HandleThrowing(Delta)

func FindPlayer() -> void:
	PlayerNode = get_tree().get_first_node_in_group("Player")
	if PlayerNode is CharacterBody2D:
		Target = PlayerNode
		PlayerFound = true
	else:
		Target = null
	
	

func HandleMovement(Delta : float) -> void:
	var Direction : Vector2 = Vector2.ZERO
	if is_instance_valid(Target):
		var Distance : float = global_position.distance_to(Target.global_position)
		if Distance > PreferredDistance + 40.0:
			Direction = TargetDirection
		elif Distance < PreferredDistance - 40.0:
			Direction = -TargetDirection
		else:
			WanderTimer -= Delta
			if WanderTimer <= 0.0:
				WanderDirection = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)).normalized()
				WanderTimer = randf_range(0.8, 1.6)
			Direction = WanderDirection
	if Direction != Vector2.ZERO:
		MovementVelocity = MovementVelocity.move_toward(Direction * MovementSpeed, Acceleration * Delta)
	else:
		MovementVelocity = MovementVelocity.move_toward(Vector2.ZERO, Friction * Delta)
	velocity = MovementVelocity
	move_and_slide()

func HandleAttacking(Delta : float) -> void:
	AttackTimer = maxf(AttackTimer - Delta, 0.0)
	if not IsTargetInAttackArea or AttackTimer > 0.0 or not is_instance_valid(Target):
		return
	Target.TakeDamage(Damage)
	AttackTimer = AttackCooldown

func HandleThrowing(Delta : float) -> void:
	ThrowTimer = maxf(ThrowTimer - Delta, 0.0)
	if ThrowTimer > 0.0 or not is_instance_valid(Target) or ProjectileScene == null:
		return
	var Distance : float = global_position.distance_to(Target.global_position)
	if Distance > ThrowRange:
		return
	ThrowProjectile()
	ThrowTimer = ThrowCooldown * randf_range(0.85, 1.15)

func ThrowProjectile() -> void:
	if ProjectileScene == null or not is_instance_valid(Target):
		return
	var ProjectileInstance = ProjectileScene.instantiate()
	if ProjectileInstance == null:
		return
	get_tree().current_scene.add_child(ProjectileInstance)
	var StartPosition : Vector2 = global_position + Vector2(0.0, -20.0 * ScaleMultiplier)
	var TargetPosition : Vector2 = Target.global_position + Vector2(randf_range(-30.0, 30.0), randf_range(-20.0, 20.0))
	var UseCoal : bool = randf() < 0.5
	ProjectileInstance.SetUp(StartPosition, TargetPosition, UseCoal)

func TakeDamage(DamageToTake : float) -> void:
	if IsDead:
		return
	Health -= DamageToTake
	HealthChanged.emit(Health, MaxHealth)
	if Health <= 0.0:
		Die()

func OnAttackAreaBodyEntered(Body) -> void:
	if Body.is_in_group("Player"):
		IsTargetInAttackArea = true

func OnAttackAreaBodyExited(Body) -> void:
	if Body.is_in_group("Player"):
		IsTargetInAttackArea = false

func Die() -> void:
	IsDead = true
	remove_from_group("Enemies")
	remove_from_group("Boss")
	EnemyKilled.emit(MoneyDropped, HonourDropped)
	queue_free()
	
func CalculateBossMaxHealth(PlayerSchnappsCount : int) -> void:
	MaxHealthMult = MaxHealth * pow(0.9, PlayerSchnappsCount)
	MaxHealthMultAssigned = true
