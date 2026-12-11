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


var GreenRobeSprite = load("res://Assets/Stocking.png")
var ItemTexture : Texture
var HasAppliedData : bool = false
 
func _ready() -> void:
	print("Item is in tree")
	ApplyItemData(Data)
	if Data != null and not HasAppliedData:
		ApplyItemData(Data)

func ApplyItemData(ItemDataResource : ItemData) -> void:
	Data = ItemDataResource
	print("Data:", Data)
	ItemName = ItemDataResource.ItemName
	print(ItemName)
	ItemCategory = ItemDataResource.ItemCategory
	Consumable = ItemDataResource.Consumable
	Weapon = ItemDataResource.Weapon
	Armour = ItemDataResource.Armour
	if Weapon:
		Ranged = ItemDataResource.Ranged
		Damage = ItemDataResource.Damage
		FireRate = ItemDataResource.FireRate
	if Armour:
		ArmourProvided = ItemDataResource.ArmourProvided
	if Consumable:
		StatAffected = ItemDataResource.StatAffected
		AmountAffected = ItemDataResource.AmountAffected
		Duration = ItemDataResource.Duration
	ItemTexture = ItemDataResource.ItemTexture
	Sprite.texture = ItemDataResource.ItemTexture
	HasAppliedData = true

#func SetSprite(_SpriteImage) -> void:
	#Sprite.texture = load("res://Assets/Stocking.png")
	#self.top_level = true
	#scale = Vector2(4.0, 4.0)
