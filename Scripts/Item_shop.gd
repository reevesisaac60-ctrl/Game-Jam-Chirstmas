extends Control

@onready var HonourLabel = $CenterThree/HonourLabel
@onready var ShopPanel = $Center/HBoxContainer/ShopPanel
@onready var ShopPanel2 = $Center/HBoxContainer/ShopPanel2
@onready var ShopPanel3 = $Center/HBoxContainer/ShopPanel3

var MainScene 

var BaseItem : PackedScene = preload("res://Scenes/Game/BaseItem.tscn")
var GreenRobeData : ItemData = preload("res://Resources/ItemData/GreenRobeData.tres")
var StockingData : ItemData = preload("res://Resources/ItemData/Stocking.tres")

func _ready():
	pass

func UpdateHonourLabel(NewHonour : float) -> void:
	HonourLabel.text = "Santa's Honour: %.2f" % NewHonour
	
func Open() -> void:
	get_tree().paused = false
	visible = true
	
func Close() -> void:
	get_tree().paused = true
	visible = false

func SetMainScene(MainNode):
	MainScene = MainNode
	MainScene.HonourChanged.connect(UpdateHonourLabel)


func _on_exit_button_pressed():
	Close()

func AddItemToShop(ItemDataParam : ItemData):
	var Item = BaseItem.instantiate()
	BaseItem.Data = ItemDataParam
	if ShopPanel.Contents == null:
		ShopPanel.Contents = Item
		ShopPanel.add_child(Item)
	elif ShopPanel2.Contents == null:
		ShopPanel2.Contents = Item
		ShopPanel2.add_child(Item)
	elif ShopPanel3.Contents == null:
		ShopPanel3.Contents = Item
		ShopPanel3.add_child(Item)

# Next things to do: Call function three times to add unique items to shop, in shop panel move item sprite to desired position and display and hold desired data
	
