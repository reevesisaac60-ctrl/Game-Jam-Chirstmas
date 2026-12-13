extends Node2D
class_name Main

signal WaveChanged(NewWave)
signal WaveCleared(ClearedWave)
signal MoneyChanged(NewMoney)
signal HonourChanged(NewHonour)
signal BossSpawned(BossNode)
signal BossDefeated

@export_category("Progression")
@export var Wave : int

@onready var EnemySpawn = $EnemySpawn
@onready var PlayerNode = $Player

var SnowmanScene : PackedScene = preload("res://Scenes/Enemies/Snowman.tscn")
var KrampusScene : PackedScene = preload("res://Scenes/Enemies/Krampus.tscn")
var WaveActive : bool = false
var EnemiesToSpawn : int = 0
var SpawnCountdown : float = 0.0
var CurrentSpawnInterval : float = 1.0
var ActiveBoss : Node = null
var BossWavePending : bool = false

func _ready() -> void:
	EnemySpawn.EnemySpawned.connect(MakeEnemyChild)
	PlayerNode.Died.connect(OnPlayerDied)
	PlayerNode.UINode.ShopInterface.NextWaveRequested.connect(OnNextWaveRequested)
	ChangeWave(0)
	PlayerNode.UINode.ShopInterface.Open(0)
	PlayerNode.SetMainScene(self)
	HonourChanged.emit(1000)

func _physics_process(Delta : float) -> void:
	HandleSpawning(Delta)

func ChangeWave(NewWave : int) -> void:
	PlayerNode.Health = PlayerNode.MaxHealth
	PlayerNode.Snowballs = PlayerNode.SnowballCapacity
	PlayerNode.UINode.UpdateSnowballsLabel(PlayerNode.Snowballs, PlayerNode.SnowballCapacity)
	Wave = NewWave
	WaveActive = true
	ActiveBoss = null
	BossWavePending = false
	EnemiesToSpawn = WaveData.GetEnemyCount(NewWave)
	CurrentSpawnInterval = WaveData.GetSpawnInterval(NewWave)
	SpawnCountdown = 0.0
	WaveChanged.emit(NewWave)
	
	if NewWave > 0 and NewWave % 10 == 0:
		BossWavePending = true
		CallDeferredSpawnBoss()

func CallDeferredSpawnBoss() -> void:
	await get_tree().process_frame
	SpawnKrampusBoss()

func SpawnKrampusBoss() -> void:
	if not BossWavePending:
		return
		
	BossWavePending = false
	
	var BossInstance = KrampusScene.instantiate()
	
	if BossInstance == null:
		return
		
	var HealthScale : float = WaveData.GetHealthMultiplier(Wave)
	BossInstance.MaxHealth = BossInstance.MaxHealth * HealthScale * 1.5
	BossInstance.Health = BossInstance.MaxHealth
	BossInstance.Damage = BossInstance.Damage * WaveData.GetDamageMultiplier(Wave)
	
	var SpawnPosition : Vector2 = EnemySpawn.GetRandomSpawnPosition()
	add_child(BossInstance)
	BossInstance.global_position = SpawnPosition
	BossInstance.EnemyKilled.connect(CheckWaveDone)
	BossInstance.EnemyKilled.connect(EnemyRewards)
	BossInstance.EnemyKilled.connect(OnBossKilled)
	ActiveBoss = BossInstance
	BossSpawned.emit(BossInstance)

func OnBossKilled(_MoneyReward : float, _HonourReward : float) -> void:
	ActiveBoss = null
	BossDefeated.emit()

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
	BossWavePending = false
	PlayerNode.UINode.GameOverScreen.Open(Wave)

func EnemyRewards(MoneyReward : float, HonourReward : float) -> void:
	PlayerNode.Money += MoneyReward
	MoneyChanged.emit(PlayerNode.Money)
	PlayerNode.Honour += HonourReward
	HonourChanged.emit(PlayerNode.Honour)
