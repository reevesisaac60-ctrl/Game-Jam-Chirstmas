extends Area2D
class_name FireHazard

@export var DamagePerTick : float = 8.0
@export var TickInterval : float = 0.4
@export var Duration : float = 4.5

var TickTimer : float = 0.0
var LifeTimer : float = 0.0
var PlayersInside : Array = []

@onready var SpriteNode : AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	body_entered.connect(OnBodyEntered)
	body_exited.connect(OnBodyExited)
	if SpriteNode:
		SpriteNode.play("Burn")

func _physics_process(Delta : float) -> void:
	LifeTimer += Delta
	if LifeTimer >= Duration:
		queue_free()
		return
	TickTimer -= Delta
	if TickTimer > 0.0:
		return
	TickTimer = TickInterval
	for PlayerNode in PlayersInside:
		if is_instance_valid(PlayerNode) and PlayerNode.has_method("TakeDamage"):
			PlayerNode.TakeDamage(DamagePerTick)

func OnBodyEntered(Body : Node2D) -> void:
	if Body.is_in_group("Player") and not PlayersInside.has(Body):
		PlayersInside.append(Body)

func OnBodyExited(Body : Node2D) -> void:
	if PlayersInside.has(Body):
		PlayersInside.erase(Body)
