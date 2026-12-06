extends CanvasLayer
class_name UI

@onready var WaveLabel = $WaveLabel
@onready var MainScene = owner.owner
@onready var health_label = $HealthLabel

var PlayerNode 

func _ready() -> void:
	PlayerNode = get_tree().get_first_node_in_group("Player")
	MainScene.WaveChanged.connect(UpdateWaveLabel)
	PlayerNode.HealthChanged.connect(UpdateHealthLabel)

func UpdateWaveLabel(NewWave : int) -> void:
	WaveLabel.text = "Wave: %d" % [NewWave]
func UpdateHealthLabel(NewHealth : int) -> void:
	health_label.text = "Health: %d" % [NewHealth]
