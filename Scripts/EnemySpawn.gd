extends Area2D

signal EnemySpawned (PositionX, PositionY)

@onready var CollisionShapeNode : CollisionShape2D = $CollisionShape2D

func SpawnEnemy() -> void:
	var SpawnPosition : Vector2 = GetRandomSpawnPosition()
	EnemySpawned.emit(SpawnPosition.x, SpawnPosition.y)

func GetRandomSpawnPosition() -> Vector2:
	if CollisionShapeNode == null or CollisionShapeNode.shape == null:
		return global_position

	var ShapeResource : Shape2D = CollisionShapeNode.shape

	if ShapeResource is RectangleShape2D:
		var RectShape : RectangleShape2D = ShapeResource as RectangleShape2D
		var HalfSize : Vector2 = RectShape.size * 0.5
		var LocalOffset : Vector2 = Vector2(randf_range(-HalfSize.x, HalfSize.x), randf_range(-HalfSize.y, HalfSize.y))
		return CollisionShapeNode.global_position + LocalOffset

	if ShapeResource is CircleShape2D:
		var CircleShape : CircleShape2D = ShapeResource as CircleShape2D
		var Radius : float = CircleShape.radius
		var Angle : float = randf() * TAU
		var Distance : float = sqrt(randf()) * Radius
		var LocalOffset : Vector2 = Vector2(cos(Angle), sin(Angle)) * Distance
		return CollisionShapeNode.global_position + LocalOffset

	return global_position
