extends Node2D

signal EnemySpawned (PositionX, PositionY)

@export var SpawnSpread : float = 24.0

var SnowmanScene : PackedScene = preload("res://Scenes/Enemies/Snowman.tscn")

func SpawnEnemy() -> void:
	var Offset := Vector2(randf_range(-SpawnSpread, SpawnSpread), randf_range(-SpawnSpread, SpawnSpread))
	EnemySpawned.emit(global_position.x + Offset.x, global_position.y + Offset.y)
