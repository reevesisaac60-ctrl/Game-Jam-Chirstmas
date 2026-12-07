extends CharacterBody2D
class_name Player

signal HealthChanged(NewHealth)
signal Died

@export_category("Movement")
@export var MovementSpeed : float = 120.0
@export var Acceleration : float = 800.0
@export var Friction : float = 1000.0

@export_category("Health")
@export var MaxHealth : float = 100.0

@export_category("Combat")
@export var SnowballScene : PackedScene
@export var ThrowCooldown : float = 0.4
@export var ThrowDistance : float = 12.0

@export_category("CombatStats")
@export var SnowballDamage := 10.0

<<<<<<< HEAD
=======
@onready var UINode = $UI
@onready var SpriteNode = $AnimatedSprite2D

>>>>>>> main
var Health : float = 100.0
var MovementVelocity : Vector2 = Vector2.ZERO # // Setting A Vector 2 Direction For Velocity And Setting It To Zero \\ #
var ThrowTimer : float = 0.0
var Alive : bool = true

func _ready() -> void:
	Health = MaxHealth

func _physics_process(Delta: float) -> void:
	HandleMovement(Delta)
	HandleThrowing(Delta)

func HandleMovement(Delta) -> void:
	var Direction = Input.get_vector("MoveLeft", "MoveRight", "MoveUp", "MoveDown")
	
	if Direction.x != 0.0:
		SpriteNode.flip_h = Direction.x < 0.0
	
	if Direction != Vector2.ZERO:
		MovementVelocity = MovementVelocity.move_toward(Direction * MovementSpeed, Acceleration * Delta)
	else:
		# // Slow Down When No Input Is Being Pressed \\ #
		MovementVelocity = MovementVelocity.move_toward(Vector2.ZERO, Friction * Delta)
	
	velocity = MovementVelocity
	move_and_slide()

func HandleThrowing(Delta: float) -> void:
	ThrowTimer = maxf(ThrowTimer - Delta, 0.0)
	
	if Input.is_action_pressed("ThrowSnowball") and ThrowTimer <= 0.0:
		ThrowSnowball()

func ThrowSnowball() -> void:
	if SnowballScene == null:
		push_error("No Snowball Scene!")
		return
	
	var AimDirection : Vector2 = global_position.direction_to(get_global_mouse_position())
	
	if AimDirection.is_zero_approx():
		return
	
	var SnowballInstance := SnowballScene.instantiate() as Snowball
	
	if SnowballInstance == null:
		return
	
	SnowballInstance.Damage = SnowballDamage
	get_tree().current_scene.add_child(SnowballInstance)
	
	SnowballInstance.global_position = global_position + AimDirection * ThrowDistance
	SnowballInstance.SetUp(AimDirection)
	ThrowTimer = ThrowCooldown

func TakeDamage(DamageToTake : float) -> void:
	if not Alive:
		return
<<<<<<< HEAD
	
=======
>>>>>>> main
	Health -= DamageToTake
	HealthChanged.emit(Health)
	
	if Health > 0.0:
		return
	
	Die()

func Die() -> void:
	if not Alive:
		return
<<<<<<< HEAD
	
=======
>>>>>>> main
	Alive = false
	Died.emit()
