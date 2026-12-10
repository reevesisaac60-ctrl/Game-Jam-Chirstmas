extends Control

@onready var HonourLabel = $CenterThree/HonourLabel
@onready var ShopPanel = $Center/HBoxContainer/ShopPanel
@onready var ShopPanel2 = $Center/HBoxContainer/ShopPanel2
@onready var ShopPanel3 = $Center/HBoxContainer/ShopPanel3

var MainScene 


var GreenRobeData : ItemData = preload("res://Resources/ItemData/GreenRobeData.tres")
var StockingData : ItemData = preload("res://Resources/ItemData/Stocking.tres")

var Items = [GreenRobeData, StockingData]

func _ready():
	AddItemToShop(RollForItemInShop())
	
	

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
	if ShopPanel.Contents == null:
		ShopPanel.AddItem(ItemDataParam)
	elif ShopPanel2.Contents == null:
		ShopPanel2.AddItem(ItemDataParam)
	elif ShopPanel3.Contents == null:
		ShopPanel3.AddItem(ItemDataParam)

func RollForItemInShop() -> ItemData:
	return Items[randi_range(0, Items.size() - 1)]

# Next things to do: Call function three times to add unique items to shop, in shop panel move item sprite to desired position and display and hold desired data
	
