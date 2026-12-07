extends Node2D
class_name Main

signal WaveChanged(NewWave)

@export_category("Progression")
@export var Wave : int 

@onready var SpawnArea = $SpawnArea

var SnowmanEnemy : PackedScene = preload("res://Scenes/Enemies/Snowman.tscn")

func _ready():
	ChangeWave(1)
	if Wave == 1:
		SpawnArea.SpawnEnemy(SnowmanEnemy)
func ChangeWave(NewWave : int):
	Wave = NewWave
	WaveChanged.emit(NewWave)
