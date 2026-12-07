extends Area2D
class_name Snowball

@export_category("Projectile")
@export var Speed : float = 300.0
@export var Lifetime : float = 2.0

var Direction : Vector2 = Vector2.ZERO
var LifetimeTimer : float = 0.0
var Damage : float = 0.0

func _ready() -> void:
	body_entered.connect(BodyEntered)

func _physics_process(Delta: float) -> void:
	global_position += Direction * Speed * Delta
	LifetimeTimer += Delta

	if LifetimeTimer >= Lifetime:
		queue_free()

func SetUp(ThrowDirection: Vector2) -> void:
	Direction = ThrowDirection.normalized()

func BodyEntered(Body: Node2D) -> void:
	if Body.has_method("TakeDamage"):
		Body.TakeDamage(Damage)
	queue_free()
