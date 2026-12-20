class_name Pawn extends IngameUnit

@export var move_speed: float = 4.0

var despawned: bool = false

func _rollback_spawn() -> void:
	despawned = false
	
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true
	
func _rollback_despawn() -> void:
	despawned = true
	
	process_mode = Node.PROCESS_MODE_DISABLED
	visible = false

@export var applied_direction: Vector2 = Vector2.ZERO
var has_a_direction: bool:
	get:
		return not applied_direction.is_zero_approx()

func _ready() -> void:
	super._ready()
