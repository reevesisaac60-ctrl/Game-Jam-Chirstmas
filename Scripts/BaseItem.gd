extends Node2D

@onready var Sprite = $Sprite2D

@export_category("ItemStats")
@export var ItemName : String
@export var ItemCategory : String
@export var Consumable : bool
@export var Weapon : bool
@export var Armour : bool

@export_category("WeaponStats")
@export var Ranged : bool
@export var Damage : float
@export var FireRate : float

@export_category("ArmourStats")
@export var ArmourProvided : float

@export_category("ConsumableStats")
@export var StatAffected : String
@export var AmountAffected : float
@export var Duration : float

@export_category("ItemData")
@export var Data : ItemData


var GreenRobeTexture = load("res://Assets/Stocking.png")
var ItemTexture : Texture
var HasAppliedData : bool = false
 
func _ready() -> void:
	print("Item is in tree")
	if Data != null and not HasAppliedData:
		ApplyItemData(Data)

func _process(_Delta) -> void:
	if not HasAppliedData and Data:
		ApplyItemData(Data)

func ApplyItemData(ItemDataResource : ItemData) -> void:
	Data = ItemDataResource
	print("Data:", Data)
	ItemName = Data.ItemName
	print(ItemName)
	ItemCategory = Data.ItemCategory
	Consumable = Data.Consumable
	Weapon = Data.Weapon
	Armour = Data.Armour
	if Weapon:
		Ranged = Data.Ranged
		Damage = Data.Damage
		FireRate = Data.FireRate
	if Armour:
		ArmourProvided = Data.ArmourProvided
	if Consumable:
		StatAffected = Data.StatAffected
		AmountAffected = Data.AmountAffected
		Duration = Data.Duration
	ItemTexture = Data.ItemTexture
	print("data set")
	#SetSprite(null)
	HasAppliedData = true

func SetSprite(_SpriteImage) -> void:
	Sprite.texture = Data.ItemTexture
	self.top_level = true
	scale = Vector2(4.0, 4.0)
