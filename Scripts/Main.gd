extends Node2D
class_name Main

signal WaveChanged(NewWave)
signal WaveCleared(ClearedWave)
signal MoneyChanged(NewMoney)
signal HonourChanged(NewHonour)

@export_category("Progression")
@export var Wave : int

@onready var EnemySpawn = $EnemySpawn
@onready var PlayerNode = $Player

var SnowmanScene : PackedScene = preload("res://Scenes/Enemies/Snowman.tscn")
var WaveActive : bool = false
var EnemiesToSpawn : int = 0
var SpawnCountdown : float = 0.0
var CurrentSpawnInterval : float = 1.0

func _ready() -> void:
	EnemySpawn.EnemySpawned.connect(MakeEnemyChild)
	PlayerNode.Died.connect(OnPlayerDied)
	PlayerNode.UINode.ShopInterface.NextWaveRequested.connect(OnNextWaveRequested)
	ChangeWave(0)

func _physics_process(Delta : float) -> void:
	HandleSpawning(Delta)

func ChangeWave(NewWave : int) -> void:
	PlayerNode.Health = PlayerNode.MaxHealth
	Wave = NewWave
	WaveActive = true
	EnemiesToSpawn = WaveData.GetEnemyCount(NewWave)
	CurrentSpawnInterval = WaveData.GetSpawnInterval(NewWave)
	SpawnCountdown = 0.0
	WaveChanged.emit(NewWave)

func HandleSpawning(Delta : float) -> void:
	if EnemiesToSpawn <= 0:
		return

	SpawnCountdown -= Delta

	if SpawnCountdown > 0.0:
		return

	EnemySpawn.SpawnEnemy()
	EnemiesToSpawn -= 1
	SpawnCountdown = randf_range(CurrentSpawnInterval * 0.5, CurrentSpawnInterval * 1.5)

func MakeEnemyChild(PositionX : float, PositionY : float) -> void:
	var Enemy = SnowmanScene.instantiate()
	var ChosenData : EnemyData = WaveData.GetEnemyDataForWave(Wave)
	Enemy.ApplyEnemyData(ChosenData)
	Enemy.ApplyWaveScaling(Wave)
	add_child(Enemy)
	Enemy.global_position.x = PositionX
	Enemy.global_position.y = PositionY
	Enemy.EnemyKilled.connect(CheckWaveDone)
	Enemy.EnemyKilled.connect(EnemyRewards)

func CheckWaveDone(_MoneyReward : float, _HonourReward : float) -> void:
	if not WaveActive or EnemiesToSpawn > 0:
		return

	if not get_tree().get_nodes_in_group("Enemies").is_empty():
		return

	WaveActive = false
	WaveCleared.emit(Wave)
	PlayerNode.UINode.ShopInterface.Open(Wave)

func OnNextWaveRequested() -> void:
	ChangeWave(Wave + 1)

func OnPlayerDied() -> void:
	WaveActive = false
	EnemiesToSpawn = 0
	PlayerNode.UINode.GameOverScreen.Open(Wave)

func EnemyRewards(MoneyReward : float, HonourReward : float) -> void:
	PlayerNode.Money += MoneyReward
	MoneyChanged.emit(PlayerNode.Money)
	PlayerNode.Honour += HonourReward
	HonourChanged.emit(PlayerNode.Honour)
