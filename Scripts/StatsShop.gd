extends Control

# I will make all functions return void once I am done btw
@onready var SpeedLabel = $Background/Center/VBoxContainer/SpeedLabel
@onready var MaxHealthLabel = $Background/Center/VBoxContainer/MaxHealthLabel
@onready var HealthRegenLabel = $Background/Center/VBoxContainer/HealthRegenLabel
@onready var ArmourLabel = $Background/Center/VBoxContainer/ArmourLabel

@onready var SpeedButton = $Background/Center/HBoxContainer/VBoxContainer2/SpeedLabel
@onready var MaxHealthButton = $Background/Center/HBoxContainer/VBoxContainer2/MaxHealthButton
@onready var HealthRegenButton = $Background/Center/HBoxContainer/VBoxContainer2/HealthRegenButton
@onready var ArmourButton = $Background/Center/HBoxContainer/VBoxContainer2/ArmourButton

# Stores how many times each stat has been upgraded
var SpeedUpgrades : int
var MaxHealthUpgrades : int
var HealthRegenUpgrades : int
var ArmourUpgrades : int

var PlayerNode : CharacterBody2D 

func _ready():
	PlayerNode = get_tree().get_first_node_in_group("Player")
	DisplayPlayerStats()
	
func DisplayPlayerStats():
	SpeedLabel.text = "Movement Speed: %d" % PlayerNode.MovementSpeed
	MaxHealthLabel.text = "Max Health: %d" % PlayerNode.MaxHealth
	HealthRegenLabel.text = "Health Regen: %d" % PlayerNode.HealthRegeneration
	ArmourLabel.text = "Armour: %d" % PlayerNode.Armour


func _on_speed_button_pressed():
	HandleButtonPresses("Speed")

func _on_max_health_button_pressed():
	HandleButtonPresses("MaxHealth")

func _on_health_regen_button_pressed():
	HandleButtonPresses("HealthRegen")

func _on_armour_button_pressed():
	HandleButtonPresses("Armour")

# Check which button is pressed, assign a cost, if PlayerNode.money is more than cost, give the stat
func HandleButtonPresses(ButtonStatName : String):
	pass
