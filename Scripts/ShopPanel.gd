extends Node2D

signal AttemptedItemPurchase(ItemPurchasedData)
var Contents

var BaseItem : PackedScene = preload("res://Scenes/Game/BaseItem.tscn")

@onready var ItemIcon = $ItemIcon
@onready var CostLabel = $PurchaseButton/CostLabel
@onready var InfoLabel = $InfoLabel

var Item

func AddItem(ItemDataParam : ItemData) -> void:
	print(ItemDataParam)
	Item = BaseItem.instantiate()
	add_child(Item)
	Item.Data = ItemDataParam
	print(Item.Data)
	Contents = Item
	print("item is:", Item)
	#Item.SetSprite(Item.Data.SpriteImage)
	InfoLabel.text = "Name: %s \nCategory: %s \n " % [Item.Data.ItemName, Item.Data.ItemCategory]
	CostLabel.text = "$%.1f" % Item.Data.Cost
	ItemIcon.texture = Item.Data.ItemTexture
	ItemIcon.scale = Vector2(10, 10)
	Item.position = Vector2(225.0, 120.0)
	Item.scale = Vector2(5.0, 5.0)
	
func RemoveItem() -> void:
	Item.queue_free()
	Contents = null
	InfoLabel.text = ""
	CostLabel.text = ""
	ItemIcon.texture = null
	
# Try to display item and item info next :)

func OnPurchaseButtonPressed() -> void:
	if Item:
		AttemptedItemPurchase.emit(Item.Data)
