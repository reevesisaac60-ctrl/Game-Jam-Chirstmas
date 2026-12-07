extends Control

signal NextWaveRequested

@onready var TitleLabel = $Center/Items/TitleLabel
@onready var NextWaveButton = $Center/Items/NextWaveButton

func _ready() -> void:
	NextWaveButton.pressed.connect(OnNextWavePressed)

func Open(ClearedWave : int = 0) -> void:
	TitleLabel.text = "Wave %d cleared" % ClearedWave
	visible = true
	get_tree().paused = true

func Close() -> void:
	visible = false
	get_tree().paused = false

func OnNextWavePressed() -> void:
	Close()
	NextWaveRequested.emit()
