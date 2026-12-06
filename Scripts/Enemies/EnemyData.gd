extends Resource
class_name EnemyData

@export_category("Identity")
@export var Name : String = "Enemy"

@export_category("Statistics")
@export var MaxHealth : float = 30.0
@export var MovementSpeed : float = 45.0
@export var ContactDamage : float = 10.0

@export_category("Rewards")
@export var CurrencyDrop : int = 3

@export_category("Visuals")
@export var Sprite : Texture2D
@export var Scale : Vector2 = Vector2.ONE
