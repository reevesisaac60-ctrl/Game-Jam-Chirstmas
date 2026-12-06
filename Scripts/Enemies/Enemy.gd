extends CharacterBody2D
class_name Enemy

@export var Data : EnemyData

@export_category("Combat")
@export var KnockbackResistance : float = 1.0
@export var ContactDamageCooldown : float = 1.0

@export_category("Juice")
@export var KnockbackRecovery : float = 500.0
@export var HitFlashDuration : float = 0.2
@export var JuiceSpeed : float = 12.0

@onready var Sprite : Sprite2D = $Sprite2D
@onready var ContactArea : Area2D = $ContactArea

var PlayerTarget : Node2D
var Health : float = 0.0
var KnockbackVelocity : Vector2 = Vector2.ZERO
var HitFlashTimer : float = 0.0
var ContactDamageTimer : float = 0.0
var IsDead : bool = false

func _ready() -> void:
	if Data == null:
		push_error("No EnemyData!")
		queue_free()
		return

	Health = Data.MaxHealth
	Sprite.texture = Data.Sprite
	Sprite.scale = Data.Scale
	FindPlayer()

func _physics_process(delta: float) -> void:
	if IsDead:
		return

	HandleMovement(delta)
	HandleKnockback(delta)
	HandleHitFlash(delta)
	HandleContactDamage(delta)

func FindPlayer() -> void:
	var PlayerNode := get_tree().get_first_node_in_group("Player")

	if PlayerNode is Node2D:
		PlayerTarget = PlayerNode
	else:
		PlayerTarget = null

func HandleMovement(delta: float) -> void:
	if not is_instance_valid(PlayerTarget):
		FindPlayer()

	if not is_instance_valid(PlayerTarget):
		velocity = KnockbackVelocity
		move_and_slide()
		return

	var Direction := global_position.direction_to(PlayerTarget.global_position)
	velocity = Direction * Data.MovementSpeed + KnockbackVelocity
	move_and_slide()

func HandleKnockback(delta: float) -> void:
	KnockbackVelocity = KnockbackVelocity.move_toward(Vector2.ZERO, KnockbackRecovery * delta)

func HandleContactDamage(delta: float) -> void:
	ContactDamageTimer = maxf(ContactDamageTimer - delta, 0.0)

	if ContactDamageTimer > 0.0:
		return

	for Body in ContactArea.get_overlapping_bodies():
		if Body.is_in_group("Player") and Body.has_method("TakeDamage"):
			Body.TakeDamage(Data.ContactDamage)
			ContactDamageTimer = ContactDamageCooldown
			break

func TakeDamage(Damage: float, Knockback: Vector2 = Vector2.ZERO) -> void:
	if IsDead:
		return

	Health -= Damage
	KnockbackVelocity += Knockback / maxf(KnockbackResistance, 0.1)

	HitFlashTimer = HitFlashDuration
	Sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)

	print(Data.Name, " hit! Health: ", Health)

	if Health <= 0.0:
		Die()

func HandleHitFlash(delta: float) -> void:
	if HitFlashTimer <= 0.0:
		return

	HitFlashTimer = maxf(HitFlashTimer - delta, 0.0)

	if HitFlashTimer <= 0.0:
		Sprite.modulate = Color.WHITE

func Die() -> void:
	IsDead = true
	velocity = Vector2.ZERO
	queue_free()
