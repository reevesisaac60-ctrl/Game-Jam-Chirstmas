extends Area2D
class_name SnowBall

@export var Speed : float = 300.0
@export var Lifetime : float = 2.0
@export var KnockbackForce : float = 100.0

var Direction : Vector2 = Vector2.ZERO
var Damage : float = 10.0
var LifetimeTimer : float = 0.0

func _ready() -> void:
	collision_layer = 8
	collision_mask = 4
	body_entered.connect(BodyEntered)

func _physics_process(delta: float) -> void:
	global_position += Direction * Speed * delta
	LifetimeTimer += delta
	
	if LifetimeTimer >= Lifetime:
		queue_free()

func SetUp(ThrowDir: Vector2, ThrowDamage: float) -> void:
	Direction = ThrowDir.normalized()
	Damage = ThrowDamage

func BodyEntered(Body: Node2D) -> void:
	if Body.has_method("TakeDamage"):
		Body.TakeDamage(Damage, Direction * KnockbackForce)
	
	queue_free()
