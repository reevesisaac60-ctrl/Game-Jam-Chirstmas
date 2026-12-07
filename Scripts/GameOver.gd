extends Control

@onready var ResultLabel = $Center/Items/ResultLabel
@onready var RestartButton = $Center/Items/RestartButton

func _ready() -> void:
	RestartButton.pressed.connect(OnRestartPressed)

func Open(ReachedWave : int) -> void:
	ResultLabel.text = "You reached wave %d" % ReachedWave
	visible = true
	get_tree().paused = true

func OnRestartPressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
