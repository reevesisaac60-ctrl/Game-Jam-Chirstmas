extends Control

signal ItemAddedToInventory(AddedItemData : ItemData)


@onready var HonourLabel = $CenterThree/HonourLabel
@onready var ShopPanel = $Center/HBoxContainer/ShopPanel
@onready var ShopPanel2 = $Center/HBoxContainer/ShopPanel2
@onready var ShopPanel3 = $Center/HBoxContainer/ShopPanel3
@onready var ErrorLabel = $ErrorLabel

var MainScene 
var PlayerHonour : float

var GreenRobeData : ItemData = preload("res://Resources/ItemData/GreenRobeData.tres")
var StockingData : ItemData = preload("res://Resources/ItemData/Stocking.tres")
var SchnappsData : ItemData = preload("res://Resources/ItemData/Schnapps.tres")
var ShovelData : ItemData = preload("res://Resources/ItemData/Shovel.tres")

var ItemDatas = [GreenRobeData, StockingData, SchnappsData, ShovelData]

func _ready() -> void:
	for PanelNode in range(0 , 3):
		AddItemToShop(RollForItemInShop())
	ShopPanel.AttemptedItemPurchase.connect(HandleItemPurchasing)
	ShopPanel2.AttemptedItemPurchase.connect(HandleItemPurchasing)
	ShopPanel3.AttemptedItemPurchase.connect(HandleItemPurchasing)	
	

func UpdateHonourLabel(NewHonour : float) -> void:
	HonourLabel.text = "Santa's Honour: %.2f" % NewHonour
	PlayerHonour = NewHonour
	
func Open() -> void:
	visible = true
	
func Close() -> void:
	visible = false

func SetMainScene(MainNode) -> void:
	MainScene = MainNode
	MainScene.HonourChanged.connect(UpdateHonourLabel)

func _on_exit_button_pressed() -> void:
	visible = false

func AddItemToShop(ItemDataParam : ItemData) -> void:
	if ShopPanel.Contents == null:
		ShopPanel.AddItem(ItemDataParam)
	elif ShopPanel2.Contents == null:
		ShopPanel2.AddItem(ItemDataParam)
	elif ShopPanel3.Contents == null:
		ShopPanel3.AddItem(ItemDataParam)

func RollForItemInShop() -> ItemData:
	return ItemDatas[randi_range(0, ItemDatas.size() - 1)]
	
func HandleItemPurchasing(PurchasedItemData) -> void:
	print("pir: ", PurchasedItemData)
	if PlayerHonour >= PurchasedItemData.Cost:
		ItemAddedToInventory.emit(PurchasedItemData)
		RerollShop()
	else:
		DisplayInsufficientHonour()
		
func DisplayInsufficientHonour() -> void:
	var WarningTimer = get_tree().create_timer(1.2)
	ErrorLabel.text = "You don't have enough honour for that!"
	await WarningTimer.timeout
	ErrorLabel.text = ""

func RerollShop() -> void:
	ShopPanel.RemoveItem()
	ShopPanel2.RemoveItem()
	ShopPanel3.RemoveItem()
	for PanelNode in range(0 , 3):
		AddItemToShop(RollForItemInShop())

# Next things to do: Call function three times to add unique items to shop, in shop panel move item sprite to desired position and display and hold desired data
	
