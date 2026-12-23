extends Node3D
class_name CustomGameMechanics

## Auto-authored by OmniGame Architect for: Metropolis San Andreas World (open_world_city)

var mission_score: int = 0
var elapsed_time: float = 0.0
var wave_index: int = 1
var active_biome_sectors: int = 529

func _ready() -> void:
	print("[OmniGame] Initialized Metropolis San Andreas World with %d open-world sectors" % active_biome_sectors)

func _process(delta: float) -> void:
	elapsed_time += delta

func register_objective_complete(points: int) -> void:
	mission_score += points
	wave_index += 1
