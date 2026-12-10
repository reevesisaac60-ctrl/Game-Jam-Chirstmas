extends Node2D

var Contents

var BaseItem : PackedScene = preload("res://Scenes/Game/BaseItem.tscn")

@onready var InfoLabel = $InfoLabel

func AddItem(ItemDataParam : ItemData):
	var Item = BaseItem.instantiate()
	Item.Data = ItemDataParam
	Contents = Item
	print(Item)
	#Item.SetSprite(Item.Data.SpriteImage)
	InfoLabel.text = "Name: %s \n Category: %s \n " % [Item.ItemName, Item.ItemCategory]
	
# Try to display item and item info next :)
