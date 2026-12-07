extends Node2D

signal EnemySpawned (PositionX, PositionY)

var SnowmanScene : PackedScene = preload("res://Scenes/Enemies/Snowman.tscn")

func SpawnEnemy():
	EnemySpawned.emit(global_position.x, global_position.y)
