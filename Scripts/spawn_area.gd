extends Area2D

@onready var CollisionShape2d = $CollisionShape2D

func SpawnEnemy(EnemyToSpawn : PackedScene) -> void:
	var Enemy = EnemyToSpawn.instantiate()
	Enemy.global_position = Vector2(200, 200)
	add_child(Enemy)
