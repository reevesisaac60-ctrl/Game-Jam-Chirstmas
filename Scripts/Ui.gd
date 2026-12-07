extends CanvasLayer
class_name UI

@onready var WaveLabel = $WaveLabel
@onready var MainScene = owner.owner
@onready var HealthLabel = $HealthLabel

var PlayerNode 

func _ready() -> void:
	PlayerNode = get_tree().get_first_node_in_group("Player")
	MainScene.WaveChanged.connect(UpdateWaveLabel)
	# PlayerNode.HealthChanged.connect(UpdateHealthLabel)

# When the Wave is changed, this function changes the text displayed
func UpdateWaveLabel(NewWave : int) -> void:
	WaveLabel.text = "Wave: %d" % [NewWave]
	
# When Health is changed, this function changes the text displayed
# func UpdateHealthLabel(NewHealth : int) -> void:
	# print(NewHealth)
	# HealthLabel.text = "Health: %d" % [NewHealth]
