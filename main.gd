extends Node2D

const PLAYER_SCENE = preload("res://content/player.tscn")

@onready var world: World = $World

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ECS.world = world
	var player: Player = PLAYER_SCENE.instantiate()
	
	ECS.world.add_entity(player)
	
	var interactible = preload("res://content/simple_interactible.tscn").instantiate()
	
	ECS.world.add_entity(interactible)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ECS.world:
		ECS.process(delta, "input")
		ECS.process(delta, "debug")
		ECS.process(delta, "render")
		
		EventBus.clear()

func _physics_process(delta: float) -> void:
	if ECS.world:
		ECS.process(delta, "physics")
	
	EventBus.clear()
