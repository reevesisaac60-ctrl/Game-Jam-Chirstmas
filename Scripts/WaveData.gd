extends Node
# Increasing scaling will leave old values for reference and chance to revert
const CrankBase : float = 1.25 #1.18 
const DamageBase : float = 1.2 #1.12
const SpeedBase : float = 1.1 #1.05
const MaxSpeedMultiplier : float = 3.0 #2.5

const BaseEnemyCount : int = 5
const EnemiesPerWave : int = 3
const MaxEnemyCount : int = 80

const BaseSpawnInterval : float = 1.0 #1.5
const SpawnIntervalDecay : float = 0.90 #0.93
const MinSpawnInterval : float = 0.10 #0.15

var SmallSnowmanData : EnemyData = preload("res://Resources/Enemies/SmallSnowman.tres")
var MediumSnowmanData : EnemyData = preload("res://Resources/Enemies/MediumSnowman.tres")
var BigSnowmanData : EnemyData = preload("res://Resources/Enemies/BigSnowman.tres")

func WaveIndex(Wave : int) -> int:
	return maxi(Wave - 1, 0)

func GetCrank(Wave : int) -> float:
	return pow(CrankBase, WaveIndex(Wave))

func GetHealthMultiplier(Wave : int) -> float:
	return GetCrank(Wave)

func GetDamageMultiplier(Wave : int) -> float:
	return pow(DamageBase, WaveIndex(Wave))

func GetSpeedMultiplier(Wave : int) -> float:
	return minf(pow(SpeedBase, WaveIndex(Wave)), MaxSpeedMultiplier)

func GetEnemyCount(Wave : int) -> int:
	if Wave != 0:
		return mini(BaseEnemyCount + EnemiesPerWave * WaveIndex(Wave), MaxEnemyCount)
	else:
		return 0

func GetSpawnInterval(Wave : int) -> float:
	return maxf(BaseSpawnInterval * pow(SpawnIntervalDecay, WaveIndex(Wave)), MinSpawnInterval)

func GetEnemyDataForWave(Wave : int) -> EnemyData:
	var Index : int = WaveIndex(Wave)
	var SmallWeight : float = 1.0
	var MediumWeight : float = 1.0
	var BigWeight : float = 0.0

	if Index >= 1:
		SmallWeight = 1.5
		MediumWeight = 1.0
		BigWeight = 0.2
	if Index >= 3:
		SmallWeight = 1.2
		MediumWeight = 1.4
		BigWeight = 0.6
	if Index >= 6:
		SmallWeight = 0.8
		MediumWeight = 1.2
		BigWeight = 1.2
	if Index >= 10:
		SmallWeight = 0.5
		MediumWeight = 1.0
		BigWeight = 1.8

	var TotalWeight : float = SmallWeight + MediumWeight + BigWeight
	var Roll : float = randf() * TotalWeight

	if Roll < SmallWeight:
		return SmallSnowmanData
		
	Roll -= SmallWeight
	
	if Roll < MediumWeight:
		return MediumSnowmanData
		
	return BigSnowmanData
