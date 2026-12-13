extends CharacterBody2D
class_name Player

signal HealthChanged(NewHealth)
signal Died
signal SchnappsCountChanged(SchnappsAmount : int)

@export_category("Movement")
@export var MovementSpeed : float = 120.0
@export var Acceleration : float = 800.0
@export var Friction : float = 1000.0

@export_category("Health")
@export var MaxHealth : float = 100.0
@export var HealthRegeneration : float = 1.0

@export_category("Combat")
@export var SnowballScene : PackedScene
@export var ThrowCooldown : float = 0.4
@export var ThrowDistance : float = 12.0

@export_category("CombatStats")
@export var SnowballDamage := 10.0
@export var DamageMult : float = 1.00
@export var Armour : float = 0.0
@export var DamageTakenMultAfterArmourItem : float = 1.00
@export var DamageTakenMult : float = 1.00
@export var SnowballCapacity : int = 10
@export var Snowballs : int 
@export var SnowballPickupTime : float = 1.0
@export var SchnappsCount : int


@export_category("Currency")
@export var Money : float = 0.0
@export var Honour : float = 0.0

@onready var UINode = $UI
@onready var SpriteNode = $AnimatedSprite2D
@onready var ItemShop = $UI/ItemShop
@onready var InventoryScene = $UI/Inventory


var Health : float = 100.0
var MovementVelocity : Vector2 = Vector2.ZERO # // Setting A Vector 2 Direction For Velocity And Setting It To Zero \\ #
var ThrowTimer : float = 0.0
var Alive : bool = true
var IsHealing : bool = false
var IsCollectingSnowballs : bool = false
var Inventory = []
var ArmourItem : ItemData
var MainScene

func _ready() -> void:
	Health = MaxHealth
	Snowballs = SnowballCapacity
	ItemShop.ItemAddedToInventory.connect(AddItemToInventory)
	
	
func _unhandled_input(_Event) -> void:
	if Input.is_action_just_pressed("GatherSnow") and Snowballs != SnowballCapacity:
		var SnowballPickUpTimer = get_tree().create_timer(SnowballPickupTime)
		IsCollectingSnowballs = true
		await SnowballPickUpTimer.timeout
		IsCollectingSnowballs = false
		if Snowballs <= SnowballCapacity - 5:
			Snowballs += 5 # Hardcoded
		elif Snowballs <= SnowballCapacity:
			Snowballs = SnowballCapacity
		UINode.UpdateSnowballsLabel(Snowballs, SnowballCapacity)
	
func _physics_process(Delta: float) -> void:
	HandleMovement(Delta)
	HandleThrowing(Delta)
	HandleHealthRegeneration()


func HandleMovement(Delta) -> void:
	if not IsCollectingSnowballs:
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
	if not IsCollectingSnowballs:
		ThrowTimer = maxf(ThrowTimer - Delta, 0.0)
		
		if Input.is_action_pressed("ThrowSnowball") and ThrowTimer <= 0.0 and Snowballs > 0:
			ThrowSnowball()

func ThrowSnowball() -> void:
	if SnowballScene == null:
		push_error("No Snowball Scene!")
		return
	
	var AimDirection : Vector2 = global_position.direction_to(get_global_mouse_position())
	
	if AimDirection.is_zero_approx():
		return
	
	Snowballs -= 1
	UINode.UpdateSnowballsLabel(Snowballs, SnowballCapacity)
	var SnowballInstance := SnowballScene.instantiate() as Snowball
	
	if SnowballInstance == null:
		return
	
	SnowballInstance.Damage = SnowballDamage * DamageMult
	get_tree().current_scene.add_child(SnowballInstance)
	
	SnowballInstance.global_position = global_position + AimDirection * ThrowDistance
	SnowballInstance.SetUp(AimDirection)
	ThrowTimer = ThrowCooldown

func TakeDamage(DamageToTake : float) -> void:
	if not Alive:
		return
	Health -= DamageToTake * DamageTakenMult
	HealthChanged.emit(Health)
	if Health > 0.0:
		return
	Die()

func Die() -> void:
	if not Alive:
		return
	Alive = false
	Died.emit()

func HandleHealthRegeneration() -> void:
	if Health < MaxHealth and not IsHealing:
		IsHealing = true
		var HealthRegenerationTimer = get_tree().create_timer(1.0)
		await HealthRegenerationTimer.timeout
		if Health < MaxHealth - HealthRegeneration:
			Health += HealthRegeneration
		else:
			Health = MaxHealth
		HealthChanged.emit(Health)
		IsHealing = false

func AddItemToInventory(AddedItemData : ItemData) -> void:
	Inventory.append(AddedItemData)
	InventoryScene.UpdateInventoryLabel(Inventory)
	Honour -= AddedItemData.Cost
	if AddedItemData.Armour and AddedItemData.ArmourProvided > (1 - DamageTakenMultAfterArmourItem):
		ArmourItem = AddedItemData
		DamageTakenMultAfterArmourItem = 1.0 - AddedItemData.ArmourProvided
		print(DamageTakenMultAfterArmourItem)
		UINode.StatsShop.CalculatePlayerStats()
	if AddedItemData.ItemCategory == "Storage":
		UpdateSnowballCapacity(AddedItemData.Capacity)
	if AddedItemData.ItemName == "Schnapps":
		CalculateSchnappsCount()
		SchnappsCountChanged.emit(SchnappsCount)
	if AddedItemData.UniqueStatName == "ShovelSpeed":
		SnowballPickupTime = AddedItemData.UniqueStatAmount
		
	MainScene.HonourChanged.emit(Honour)
	
func SetMainScene(NewMainScene) -> void:
	MainScene = NewMainScene
	
func CheckForStockings() -> int:
	print("Checking for stockings")
	var StockingsFound : int = 0
	for Item in Inventory:
		if Item.ItemName == "Stocking":
			StockingsFound += 1
	return StockingsFound
	
func UpdateSnowballCapacity(CapacityPer : int) -> void:
	SnowballCapacity = 10 + CheckForStockings() * CapacityPer
	UINode.UpdateSnowballsLabel(Snowballs, SnowballCapacity)
	
func CalculateSchnappsCount() -> void:
	SchnappsCount = 0
	for Item in Inventory:
		if Item.ItemName == "Schnapps":
			SchnappsCount += 1
	
	
