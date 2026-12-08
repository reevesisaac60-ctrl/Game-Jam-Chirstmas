extends Node

# // All These Constants Change Over Waves \\ #

const CrankBase : float = 1.18
const DamageBase : float = 1.12
const SpeedBase : float = 1.05
const MaxSpeedMultiplier : float = 2.5

const BaseEnemyCount : int = 5
const EnemiesPerWave : int = 3
const MaxEnemyCount : int = 80

const BaseSpawnInterval : float = 1.5
const SpawnIntervalDecay : float = 0.93
const MinSpawnInterval : float = 0.15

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

# // Basic Stuff Affected By The Crank \\ #
