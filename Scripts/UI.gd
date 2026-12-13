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
@onready var BossHealthBar = $BossHealthBar
@onready var BossHealthLabel = $BossHealthLabel

var MainScene
var PlayerNode
var TrackedBoss : Node = null

func _ready() -> void:
	MainScene = get_tree().get_first_node_in_group("Main")
	PlayerNode = get_tree().get_first_node_in_group("Player")
	HealthLabel.text = "Health: %d" % PlayerNode.MaxHealth
	UpdateMoneyLabel(PlayerNode.Money)
	UpdateSnowballsLabel(PlayerNode.SnowballCapacity, PlayerNode.SnowballCapacity)
	MainScene.WaveChanged.connect(UpdateWaveLabel)
	PlayerNode.HealthChanged.connect(UpdateHealthLabel)
	MainScene.MoneyChanged.connect(UpdateMoneyLabel)
	MainScene.BossSpawned.connect(OnBossSpawned)
	MainScene.BossDefeated.connect(OnBossDefeated)
	StatsShop.Close()
	ShopInterface.StatsShopTriggered.connect(StatsShop.Open)
	ShopInterface.ItemShopTriggered.connect(ItemShop.Open)
	ItemShop.SetMainScene(MainScene)
	HideBossHealthBar()
	ShopInterface.NextWaveRequested.connect(ItemShop.RerollShop)

func UpdateWaveLabel(NewWave : int) -> void:
	WaveLabel.text = "Wave: %d  Crank: x%.1f" % [NewWave, WaveData.GetCrank(NewWave)]

func UpdateHealthLabel(NewHealth : float) -> void:
	HealthLabel.text = "Health: %d" % maxi(int(NewHealth), 0)

func UpdateMoneyLabel(NewMoney : float) -> void:
	MoneyLabel.text = "Money: %d" % NewMoney

func UpdateSnowballsLabel(NewSnowballs : int, NewSnowballCapacity : int):
	SnowballsLabel.text = "Snowballs: %d / %d" % [NewSnowballs, NewSnowballCapacity]

func OnBossSpawned(BossNode : Node) -> void:
	TrackedBoss = BossNode
	if TrackedBoss.has_signal("HealthChanged"):
		TrackedBoss.HealthChanged.connect(UpdateBossHealthBar)
	ShowBossHealthBar()
	if TrackedBoss.get("MaxHealth") != null:
		UpdateBossHealthBar(TrackedBoss.Health, TrackedBoss.MaxHealth * TrackedBoss.MaxHealthMult)

func OnBossDefeated() -> void:
	TrackedBoss = null
	HideBossHealthBar()

func UpdateBossHealthBar(CurrentHealth : float, MaxHealthValue : float) -> void:
	if BossHealthBar == null:
		return
	BossHealthBar.max_value = MaxHealthValue
	BossHealthBar.value = maxf(CurrentHealth, 0.0)
	if BossHealthLabel:
		BossHealthLabel.text = "Krampus: %d / %d" % [maxi(int(CurrentHealth), 0), int(MaxHealthValue)]

func ShowBossHealthBar() -> void:
	if BossHealthBar:
		BossHealthBar.visible = true
	if BossHealthLabel:
		BossHealthLabel.visible = true

func HideBossHealthBar() -> void:
	if BossHealthBar:
		BossHealthBar.visible = false
	if BossHealthLabel:
		BossHealthLabel.visible = false
