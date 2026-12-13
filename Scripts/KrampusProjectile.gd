extends Area2D
class_name KrampusProjectile

@export var Gravity : float = 480.0
@export var Lifetime : float = 4.0
@export var StickDamage : float = 18.0
@export var CoalDamage : float = 22.0
@export var FireChance : float = 0.20
@export var FireHazardScene : PackedScene

var Velocity : Vector2 = Vector2.ZERO
var LifetimeTimer : float = 0.0
var HasLanded : bool = false
var IsCoal : bool = false
var Damage : float = 18.0
var TargetLanding : Vector2 = Vector2.ZERO
var StartPosition : Vector2 = Vector2.ZERO
var FlightTime : float = 0.0
var Elapsed : float = 0.0
var HitPlayer : bool = false

@onready var SpriteNode : Sprite2D = $Sprite2D

func _ready() -> void:
	body_entered.connect(OnBodyEntered)
	monitorable = true
	monitoring = true

func SetUp(FromPosition : Vector2, ToPosition : Vector2, UseCoal : bool) -> void:
	global_position = FromPosition
	StartPosition = FromPosition
	TargetLanding = ToPosition
	IsCoal = UseCoal
	if IsCoal:
		Damage = CoalDamage
		if SpriteNode and ResourceLoader.exists("res://Assets/Coal.png"):
			SpriteNode.texture = load("res://Assets/Coal.png")
	else:
		Damage = StickDamage
		if SpriteNode and ResourceLoader.exists("res://Assets/Twig.png"):
			SpriteNode.texture = load("res://Assets/Twig.png")
	var HorizontalDistance : float = ToPosition.x - FromPosition.x
	var VerticalDistance : float = ToPosition.y - FromPosition.y
	FlightTime = clampf(absf(HorizontalDistance) / 180.0 + 0.35, 0.45, 1.4)
	var InitialVertical : float = (VerticalDistance - 0.5 * Gravity * FlightTime * FlightTime) / FlightTime
	Velocity = Vector2(HorizontalDistance / FlightTime, InitialVertical)

func _physics_process(Delta : float) -> void:
	if HasLanded:
		return
	Elapsed += Delta
	LifetimeTimer += Delta
	if LifetimeTimer >= Lifetime:
		queue_free()
		return
	Velocity.y += Gravity * Delta
	global_position += Velocity * Delta
	if Elapsed >= FlightTime and Velocity.y > 0.0:
		Land()

func OnBodyEntered(Body : Node2D) -> void:
	if HasLanded:
		return
	if Body.is_in_group("Player") and Body.has_method("TakeDamage"):
		Body.TakeDamage(Damage)
		HitPlayer = true
		queue_free()

func Land() -> void:
	if HasLanded:
		return
	HasLanded = true
	global_position.y = TargetLanding.y
	if not HitPlayer and randf() < FireChance:
		SpawnFire()
	queue_free()

func SpawnFire() -> void:
	if FireHazardScene == null:
		return
	var FireInstance = FireHazardScene.instantiate()
	if FireInstance == null:
		return
	get_tree().current_scene.add_child(FireInstance)
	FireInstance.global_position = global_position
