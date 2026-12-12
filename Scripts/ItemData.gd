extends Resource
class_name ItemData

@export_category("ItemStats")
@export var ItemName : String 
@export var ItemCategory : String
@export var ItemTexture : Texture2D
@export var Cost : float
@export var Consumable : bool 
@export var Weapon : bool 
@export var Armour : bool 
@export var Storage : bool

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

@export_category("StorageStats")
@export var StoresSnow : bool
@export var Capacity : int

@export_category("UniqueStats")
@export var UniqueStatName : String
@export var UniqueStatAmount : float
