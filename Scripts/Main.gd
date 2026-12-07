extends Node2D
class_name Main

signal WaveChanged(NewWave)

@export_category("Progression")
@export var Wave : int 

@onready var EnemySpawn = $EnemySpawn
@onready var PlayerNode = $Player

var SnowmanScene : PackedScene = preload("res://Scenes/Enemies/Snowman.tscn")
var SpawningFinished : bool 
func _ready() -> void:
	EnemySpawn.EnemySpawned.connect(MakeEnemyChild)
	ChangeWave(1)

func ChangeWave(NewWave : int) -> void:
	PlayerNode.UINode.ShopInterface.Open()
	Wave = NewWave
	WaveChanged.emit(NewWave)
	SpawnWave()

func MakeEnemyChild(PositionX : float, PositionY : float) -> void:
	var Enemy = SnowmanScene.instantiate()
	add_child(Enemy)
	Enemy.global_position.x = PositionX
	Enemy.global_position.y = PositionY
	Enemy.EnemyKilled.connect(CheckWaveDone)

func SpawnWave() -> void:
	if Wave == 1:
		for I in range (0, 5):
			EnemySpawn.SpawnEnemy()
			var EnemySpawnCooldown = get_tree().create_timer(randf_range(0.5, 2.5))
			await EnemySpawnCooldown.timeout
			SpawningFinished = true

func CheckWaveDone() -> void:
	if not get_tree().get_nodes_in_group("Enemies").is_empty():
		return
	ChangeWave(Wave + 1)
