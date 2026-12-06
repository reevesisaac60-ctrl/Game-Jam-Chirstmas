extends CharacterBody2D
class_name Player

@export_category("Movement")
@export var MovementSpeed : float = 120.0
@export var Acceleration : float = 600.0
@export var Friction : float = 800.0

@export_category("Health")
@export var MaxHealth : float = 100.0
@export var DamageInvulnerability : float = 0.5

@export_category("Combat")
@export var SnowBallScene : PackedScene = preload("res://Scenes/Projectiles/SnowBall.tscn")
@export var ThrowCooldown : float = 0.4
@export var SnowBallDamage : float = 10.0
@export var ThrowRecoil : float = 35.0

@export_category("Juice")
@export var MovementTilt : float = 0.12
@export var SquashAmount : float = 0.08
@export var JuiceSpeed : float = 10.0

@export_category("Damage Effects")
@export var HitFlashDuration : float = 0.2

@onready var Sprite : Sprite2D = $Sprite2D
@onready var Camera : Camera2D = $Camera2D

var Health : float = 100.0
var IsDead : bool = false
var InvulnerabilityTimer : float = 0.0
var ThrowTimer : float = 0.0
var HitFlashTimer : float = 0.0
var MovementVelocity : Vector2 = Vector2.ZERO
var RecoilVelocity : Vector2 = Vector2.ZERO
var OriginalScale : Vector2

func _ready() -> void:
	Health = MaxHealth
	OriginalScale = Sprite.scale
	Camera.position_smoothing_enabled = true
	Camera.position_smoothing_speed = 5.0

func _physics_process(delta: float) -> void:
	HandleMovement(delta)
	HandleThrowing(delta)
	HandleJuice(delta)
	HandleHitFlash(delta)
	InvulnerabilityTimer = maxf(InvulnerabilityTimer - delta, 0.0)

func HandleMovement(delta: float) -> void:
	var Direction := Input.get_vector("MoveLeft", "MoveRight", "MoveUp", "MoveDown")

	if Direction != Vector2.ZERO:
		MovementVelocity = MovementVelocity.move_toward(Direction * MovementSpeed, Acceleration * delta)
	else:
		MovementVelocity = MovementVelocity.move_toward(Vector2.ZERO, Friction * delta)
	
	RecoilVelocity = RecoilVelocity.move_toward(Vector2.ZERO, Friction * delta)
	velocity = MovementVelocity + RecoilVelocity
	move_and_slide()

func TakeDamage(Damage: float) -> void:
	if IsDead or InvulnerabilityTimer > 0.0:
		return

	Health = maxf(Health - Damage, 0.0)
	InvulnerabilityTimer = DamageInvulnerability
	HitFlashTimer = HitFlashDuration
	Sprite.self_modulate = Color(1.0, 0.25, 0.25)

	print("Player Health: ", Health)

	if Health <= 0.0:
		Die()

func Die() -> void:
	if IsDead:
		return

	IsDead = true
	velocity = Vector2.ZERO
	MovementVelocity = Vector2.ZERO
	RecoilVelocity = Vector2.ZERO

	set_physics_process(false)

	print("Player died!")

func HandleThrowing(delta: float) -> void:
	ThrowTimer = maxf(ThrowTimer - delta, 0.0)
	
	if Input.is_action_just_pressed("ThrowSnowball") and ThrowTimer <= 0.0:
		ThrowSnowBall()

func ThrowSnowBall() -> void:
	var AimDir := global_position.direction_to(get_global_mouse_position())
	
	if AimDir.is_zero_approx():
		return
	
	var Projectile = SnowBallScene.instantiate() as SnowBall
	
	if Projectile == null:
		return
	
	get_tree().current_scene.add_child(Projectile)
	
	Projectile.global_position = global_position + AimDir * 12.0
	Projectile.SetUp(AimDir, SnowBallDamage)
	RecoilVelocity -= AimDir * ThrowRecoil
	ThrowTimer = ThrowCooldown

func HandleJuice(delta: float) -> void:
	var SpeedRatio := clampf(MovementVelocity.length() / MovementSpeed, 0.0, 1.0)
	
	var TargetRotation := MovementVelocity.x * MovementTilt / MovementSpeed
	Sprite.rotation = lerpf(Sprite.rotation, TargetRotation, JuiceSpeed * delta)
	
	var TargetScale := OriginalScale
	TargetScale.x *= 1.0 + SpeedRatio * SquashAmount
	TargetScale.y *= 1.0 - SpeedRatio * SquashAmount
	Sprite.scale = Sprite.scale.lerp(TargetScale, JuiceSpeed * delta)

func HandleHitFlash(delta: float) -> void:
	if HitFlashTimer <= 0.0:
		return

	HitFlashTimer = maxf(HitFlashTimer - delta, 0.0)

	if HitFlashTimer <= 0.0:
		Sprite.self_modulate = Color.WHITE
