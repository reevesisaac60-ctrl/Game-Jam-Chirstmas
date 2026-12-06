extends Node2D
class_name Main

signal WaveChanged(NewWave)

@export_category("Progression")
@export var Wave : int 

func _ready():
	ChangeWave(1)
func ChangeWave(NewWave : int):
	Wave = NewWave
	WaveChanged.emit(NewWave)
