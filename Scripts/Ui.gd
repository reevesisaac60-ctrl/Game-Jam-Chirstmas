extends Node2D

@onready var wave_label = $WaveLabel
@onready var MainScene = owner

@export var TargetObject : CharacterBody2D

func _ready():
	MainScene.WaveChanged.connect(UpdateWaveLabel)

func UpdateWaveLabel(NewWave : int):
	wave_label.text = "Wave: %d" % [NewWave]

func _physics_process(_Delta):
	global_position = TargetObject.global_position
