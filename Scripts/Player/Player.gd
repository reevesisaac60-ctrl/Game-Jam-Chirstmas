extends CharacterBody2D
class_name Player

@export_category("Movement")
@export var MovementSpeed : float = 120.0
@export var Acceleration : float = 600.0
@export var Friction : float = 800.0

@export_category("Combat")
@export var SnowBallScene : PackedScene = preload("res://Scenes/Projectiles/SnowBall.tscn")
@export var ThrowCooldown : float = 0.4
@export var SnowBallDamage : float = 10.0
@export var ThrowRecoil : float = 35.0

@export_category("Juice")
@export var MovementTilt : float = 0.12
@export var SquashAmount : float = 0.08
@export var JuiceSpeed : float = 10.0

@onready var Sprite : Sprite2D = $Sprite2D
@onready var Camera : Camera2D = $Camera2D

var ThrowTimer : float = 0.0
var MovementVelocity : Vector2 = Vector2.ZERO
var RecoilVelocity : Vector2 = Vector2.ZERO
var OriginalScale : Vector2

func _ready() -> void:
	OriginalScale = Sprite.scale
	Camera.position_smoothing_enabled = true
	Camera.position_smoothing_speed = 5.0

func _physics_process(delta: float) -> void:
	HandleMovement(delta)
	HandleThrowing(delta)
	HandleJuice(delta)

func HandleMovement(delta: float) -> void:
	var Direction := Input.get_vector("MoveLeft", "MoveRight", "MoveUp", "MoveDown")

	if Direction != Vector2.ZERO:
		MovementVelocity = MovementVelocity.move_toward(Direction * MovementSpeed, Acceleration * delta)
	else:
		MovementVelocity = MovementVelocity.move_toward(Vector2.ZERO, Friction * delta)
	
	RecoilVelocity = RecoilVelocity.move_toward(Vector2.ZERO, Friction * delta)
	velocity = MovementVelocity + RecoilVelocity
	move_and_slide()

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
