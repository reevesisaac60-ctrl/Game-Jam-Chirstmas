extends Node2D

var Contents

var BaseItem : PackedScene = preload("res://Scenes/Game/BaseItem.tscn")

func AddItem(ItemDataParam : ItemData):
	var Item = BaseItem.instantiate()
	Item.Data = ItemDataParam
	print(Item)
	Item.SetSprite(Item.Data.SpriteImage)
# Try to display item and item info next :)
