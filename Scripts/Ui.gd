extends CanvasLayer
class_name UI

@onready var WaveLabel = $WaveLabel
@onready var MainScene = owner.owner

func _ready():
	MainScene.WaveChanged.connect(UpdateWaveLabel)

func UpdateWaveLabel(NewWave : int):
	WaveLabel.text = "Wave: %d" % [NewWave]
