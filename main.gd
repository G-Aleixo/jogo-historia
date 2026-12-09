extends Node2D

const PLAYER_SCENE = preload("res://content/player.tscn")

@onready var world: World = $World

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ECS.world = world
	var player: Player = PLAYER_SCENE.instantiate()
	
	ECS.world.add_entity(player)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ECS.world:
		ECS.process(delta, "input")

func _physics_process(delta: float) -> void:
	if ECS.world:
		ECS.process(delta, "physics")
