extends CanvasLayer
class_name UI

@onready var WaveLabel = $WaveLabel
@onready var HealthLabel = $HealthLabel
@onready var ShopInterface = $ShopInterface
@onready var GameOverScreen = $GameOver
@onready var StatsShop = $StatsShop
@onready var MoneyLabel = $MoneyLabel
@onready var SnowballsLabel = $SnowballsLabel
@onready var ItemShop = $ItemShop

var MainScene
var PlayerNode

func _ready() -> void:
	MainScene = get_tree().get_first_node_in_group("Main")
	PlayerNode = get_tree().get_first_node_in_group("Player")
	HealthLabel.text = "Health: %d" % PlayerNode.MaxHealth
	MainScene.WaveChanged.connect(UpdateWaveLabel)
	PlayerNode.HealthChanged.connect(UpdateHealthLabel)
	MainScene.MoneyChanged.connect(UpdateMoneyLabel)
	StatsShop.Close()
	ShopInterface.StatsShopTriggered.connect(StatsShop.Open)
	ShopInterface.ItemShopTriggered.connect(ItemShop.Open)
	ItemShop.SetMainScene(MainScene)
	
	
func UpdateWaveLabel(NewWave : int) -> void:
	WaveLabel.text = "Wave: %d  Crank: x%.1f" % [NewWave, WaveData.GetCrank(NewWave)]

func UpdateHealthLabel(NewHealth : float) -> void:
	HealthLabel.text = "Health: %d" % maxi(int(NewHealth), 0)

func UpdateMoneyLabel(NewMoney : float) -> void:
	MoneyLabel.text = "Money: %d" % NewMoney

func UpdateSnowballsLabel(NewSnowballs : int, NewSnowballCapacity : int):
	SnowballsLabel.text = "Snowballs: %d / %d" % [NewSnowballs, NewSnowballCapacity]
