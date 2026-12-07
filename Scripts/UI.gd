extends CanvasLayer
class_name UI

@onready var WaveLabel = $WaveLabel
@onready var HealthLabel = $HealthLabel
<<<<<<< HEAD
=======
@onready var ShopInterface = $ShopInterface
@onready var GameOverScreen = $GameOver
>>>>>>> main

var MainScene
var PlayerNode

func _ready() -> void:
	MainScene = get_tree().get_first_node_in_group("Main")
	PlayerNode = get_tree().get_first_node_in_group("Player")
	HealthLabel.text = "Health: %d" % PlayerNode.MaxHealth
	MainScene.WaveChanged.connect(UpdateWaveLabel)
	PlayerNode.HealthChanged.connect(UpdateHealthLabel)

func UpdateWaveLabel(NewWave : int) -> void:
	WaveLabel.text = "Wave: %d  Crank: x%.1f" % [NewWave, WaveData.GetCrank(NewWave)]

func UpdateHealthLabel(NewHealth : float) -> void:
	HealthLabel.text = "Health: %d" % maxi(int(NewHealth), 0)
