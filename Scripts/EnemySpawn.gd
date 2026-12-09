extends Node2D

signal EnemySpawned (PositionX, PositionY)

@export var SpawnAreaSize : Vector2 = Vector2(400.0, 300.0)
@export var MinDistanceFromOrigin : float = 150.0

func SpawnEnemy() -> void:
	var SpawnPosition : Vector2 = GetRandomSpawnPosition()
	EnemySpawned.emit(SpawnPosition.x, SpawnPosition.y)

func GetRandomSpawnPosition() -> Vector2:
	var Attempts : int = 0
	var Candidate : Vector2 = Vector2.ZERO

	while Attempts < 20:
		Candidate = Vector2(
			randf_range(-SpawnAreaSize.x * 0.5, SpawnAreaSize.x * 0.5),
			randf_range(-SpawnAreaSize.y * 0.5, SpawnAreaSize.y * 0.5)
		)
		if Candidate.length() >= MinDistanceFromOrigin:
			return Candidate
		Attempts += 1

	var Angle : float = randf() * TAU
	return Vector2(cos(Angle), sin(Angle)) * MinDistanceFromOrigin
