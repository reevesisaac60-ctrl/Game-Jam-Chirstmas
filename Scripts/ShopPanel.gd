extends Node2D

var Contents

var BaseItem : PackedScene = preload("res://Scenes/Game/BaseItem.tscn")

@onready var ItemIcon = $ItemIcon

@onready var InfoLabel = $InfoLabel

func AddItem(ItemDataParam : ItemData):
	print(ItemDataParam)
	var Item = BaseItem.instantiate()
	add_child(Item)
	Item.Data = ItemDataParam
	Contents = Item
	print(Item)
	#Item.SetSprite(Item.Data.SpriteImage)
	InfoLabel.text = "Name: %s \n Category: %s \n " % [Item.Data.ItemName, Item.ItemCategory]
	ItemIcon.texture = Item.ItemTexture
	
# Try to display item and item info next :)
