extends Control

# I will make all functions return void once I am done btw
@onready var SpeedLabel = $Background/Center/HBoxContainer/Names/SpeedLabel
@onready var MaxHealthLabel = $Background/Center/HBoxContainer/Names/MaxHealthLabel
@onready var HealthRegenLabel = $Background/Center/HBoxContainer/Names/HealthRegenLabel
@onready var ArmourLabel = $Background/Center/HBoxContainer/Names/ArmourLabel


@onready var SpeedButton = $Background/Center/HBoxContainer/Buttons/SpeedLabel
@onready var MaxHealthButton = $Background/Center/HBoxContainer/Buttons/MaxHealthButton
@onready var HealthRegenButton = $Background/Center/HBoxContainer/Buttons/HealthRegenButton
@onready var ArmourButton = $Background/Center/HBoxContainer/Buttons/ArmourButton

@onready var SpeedCostLabel = $Background/Center/HBoxContainer/Costs/SpeedCostLabel
@onready var MaxHealthCostLabel = $Background/Center/HBoxContainer/Costs/MaxHealthCostLabel
@onready var HealthRegenCostLabel = $Background/Center/HBoxContainer/Costs/HealthRegenCostLabel
@onready var ArmourCostLabel = $Background/Center/HBoxContainer/Costs/ArmourCostLabel

# Stores how many times each stat has been upgraded
var SpeedUpgrades : int
var MaxHealthUpgrades : int
var HealthRegenUpgrades : int
var ArmourUpgrades : int

# Stores Upgrade Costs
var SpeedCost : float
var MaxHealthCost : float
var HealthRegenCost : float
var ArmourCost : float

# Stores Base Upgrade Costs
var GlobalUpgradeBaseCost : float = 100.0

# Stores Upgrade Cost Increments
var GlobalUpgradeCostIncrement : float = 1.05 # Multiplies Cost by 1.05 for each upgrade player has

var PlayerNode : CharacterBody2D 
var MainScene : Node2D

func _ready():
	PlayerNode = get_tree().get_first_node_in_group("Player")
	MainScene = get_tree().get_first_node_in_group("Main")
	DisplayPlayerStats()
	CalculateStatCosts()
	
func DisplayPlayerStats():
	SpeedLabel.text = "Movement Speed: %d" % PlayerNode.MovementSpeed
	MaxHealthLabel.text = "Max Health: %d" % PlayerNode.MaxHealth
	HealthRegenLabel.text = "Health Regen: %d" % PlayerNode.HealthRegeneration
	ArmourLabel.text = "Armour: %d" % PlayerNode.Armour

# Calculates how much each stat should cost and calls the display function and also calls function to set Player stats based on number of upgrades
func CalculateStatCosts():
	MainScene.MoneyChanged.emit(PlayerNode.Money)
	SpeedCost = GlobalUpgradeBaseCost * pow(GlobalUpgradeCostIncrement, SpeedUpgrades)
	print("speed cost:", SpeedCost)
	MaxHealthCost = GlobalUpgradeBaseCost * pow(GlobalUpgradeCostIncrement, MaxHealthUpgrades)
	HealthRegenCost = GlobalUpgradeBaseCost * pow(GlobalUpgradeCostIncrement, HealthRegenUpgrades)
	ArmourCost = GlobalUpgradeBaseCost * pow(GlobalUpgradeCostIncrement, ArmourUpgrades)
	DisplayStatCosts()
	CalculatePlayerStats()
	DisplayPlayerStats()
	
func DisplayStatCosts():
	SpeedCostLabel.text = "$%d" % SpeedCost
	MaxHealthCostLabel.text = "$%d" % MaxHealthCost
	HealthRegenCostLabel.text = "$%d" % HealthRegenCost
	ArmourCostLabel.text = "$%d" % ArmourCost
	
func _on_speed_button_pressed():
	if PlayerNode.Money >= SpeedCost:
		PlayerNode.Money -= SpeedCost
		SpeedUpgrades += 1
		CalculateStatCosts()

func _on_max_health_button_pressed():
	if PlayerNode.Money >= MaxHealthCost:
		PlayerNode.Money -= MaxHealthCost
		MaxHealthUpgrades += 1
		CalculateStatCosts()

func _on_health_regen_button_pressed():
	if PlayerNode.Money >= HealthRegenCost:
		PlayerNode.Money -= HealthRegenCost
		HealthRegenUpgrades += 1
		CalculateStatCosts()

func _on_armour_button_pressed():
	if PlayerNode.Money >= ArmourCost:
		PlayerNode.Money -= ArmourCost
		ArmourUpgrades += 1
		CalculateStatCosts()

func CalculatePlayerStats():
	PlayerNode.MovementSpeed = 120.0 + (SpeedUpgrades * 10.0)
	PlayerNode.MaxHealth = 100.0 + (MaxHealthUpgrades * 20.0)
	PlayerNode.HealthRegeneration = 1.0 + (HealthRegenUpgrades * 1.0)
	PlayerNode.Armour = 0.0 + (ArmourUpgrades * 1.0)
	PlayerNode.DamageTakenMult = PlayerNode.DamageTakenMultAfterArmourItem * pow(0.95, ArmourUpgrades)

func Open():
	visible = true
	
	
func Close():
	visible = false
	


func _on_exit_button_pressed():
	Close()
