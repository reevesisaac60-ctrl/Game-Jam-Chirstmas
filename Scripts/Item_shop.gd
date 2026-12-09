extends Control

@onready var HonourLabel = $CenterThree/HonourLabel

var MainScene 

func _ready():
	pass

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
