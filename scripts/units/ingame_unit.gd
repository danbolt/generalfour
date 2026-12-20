class_name IngameUnit extends CharacterBody3D

signal struck(enemy_hurtbox: Hitbox, hitbox: Hurtbox)

var _team: Teams.Team = Teams.Team.TEAM_1
@export var team: Teams.Team:
	get:
		return _team
	set(value):
		_team = value
		_refresh_boxes_for_team()
		
var hitboxes: Array[Hitbox] = []
var hurtboxes: Array[Hurtbox] = []
var aggroboxes: Array[Aggrobox] = []
var watchboxes: Array[Watchbox] = []

var _health: int = 20
@export var health: int:
	get:
		return _health
	set(value):
		_health = value
@export var max_health: int = 20

@export var can_take_damage: bool = true
@export var can_be_knocked_back: bool = true

var is_knocked_back: bool = false
var _knockback_direction: Vector2 = Vector2.ZERO
var _knockback_time_remaining: float = 0.0
const KNOCKBACK_SPEED: float = 12.0
var current_knockback_velocity: Vector3:
	get:
		return Vector3(_knockback_direction.x, 0.0, _knockback_direction.y) * KNOCKBACK_SPEED

var is_dead: bool:
	get:
		return health <= 0

func _refresh_boxes_for_team() -> void:
	for hitbox: Hitbox in hitboxes:
		hitbox.set_team(_team)
		
	for hurtbox: Hurtbox in hurtboxes:
		hurtbox.set_team(_team)
		
	for aggrobox: Aggrobox in aggroboxes:
		aggrobox.set_team(_team)
		
	for watchbox: Watchbox in watchboxes:
		watchbox.set_team(_team)
		
func _on_hitbox_struck(hurtbox: Hurtbox, hitbox: Hitbox) -> void:
	if is_knocked_back:
		return
		
	var mutated: bool = false
	if can_take_damage and (not is_dead):
		health = maxi(0, health - hurtbox.damage)
		mutated = true
		
	if can_be_knocked_back and (not is_dead) and (not is_zero_approx(hurtbox.knockback_duration)):
		is_knocked_back = true
		var knockback_direction := hurtbox.global_position.direction_to(global_position)
		knockback_direction.y = 0.0
		knockback_direction = knockback_direction.normalized()
		_knockback_direction = Vector2(knockback_direction.x, knockback_direction.z)
		_knockback_time_remaining = hurtbox.knockback_duration
		mutated = true
	
	struck.emit(hurtbox, hitbox)
	
	if mutated:
		NetworkRollback.mutate(self)

func _rollback_knockback_tick(delta: float) -> void:
	if not is_knocked_back:
		return
	
	_knockback_time_remaining -= delta
	if _knockback_time_remaining <= 0.0:
		is_knocked_back = false

func initialize_unit() -> void:
	var hitbox_search_results := find_children("", "Hitbox", true, false)
	hitboxes.assign(hitbox_search_results)
	for hitbox: Hitbox in hitboxes:
		hitbox.struck.connect(_on_hitbox_struck.bind(hitbox))
	
	var hurtbox_search_results := find_children("", "Hurtbox", true, false)
	hurtboxes.assign(hurtbox_search_results)
	
	var aggrobox_search_results := find_children("", "Aggrobox", true, false)
	aggroboxes.assign(aggrobox_search_results)
	
	var watchbox_search_results := find_children("", "Watchbox", true, false)
	watchboxes.assign(watchbox_search_results)
	
	_refresh_boxes_for_team()
	
	health = max_health
	
	is_knocked_back = false
	_knockback_direction = Vector2.ZERO
	_knockback_time_remaining = 0.0

## This should likely be overridden as per your needs
func _ready() -> void:
	initialize_unit()
