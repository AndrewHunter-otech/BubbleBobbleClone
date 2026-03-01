extends Node2D

const LEVELS := [
	"res://scenes/levels/level_1.tscn",
	"res://scenes/levels/level_2.tscn",
	"res://scenes/levels/level_3.tscn"
]

const ENEMY_SCENE := preload("res://scenes/entity/enemy/enemy.tscn")

@export var additional_enemies_to_spawn := 2

var level_index = 0
var enemies_to_spawn = 0

@onready var score: int = 0:
	set(new_value):
		score = new_value
		$GUI/Score.text = "Score: %d" % score

func _ready() -> void:
	next_level()

func _process(delta: float) -> void:
	if $Entities.get_children().size() <= 1 and enemies_to_spawn == 0:
		next_level()

func next_level():
	for child in $Level.get_children():
		$Level.remove_child(child)
		child.queue_free()
	
	for child in $Entities.get_children():
		if child is not Player:
			$Entities.remove_child(child)
			child.queue_free()
	
	$Entities/Player.global_position = Vector2(400, 100)
	($Entities/Player as Player).hitpoints = 3

	var level_packed: PackedScene = load(LEVELS[level_index % LEVELS.size()])
	var level := level_packed.instantiate()
	$Level.add_child(level)
	
	level_index += 1
	
	enemies_to_spawn = level_index + additional_enemies_to_spawn


func _on_enemy_spawn_timer_timeout() -> void:
	if enemies_to_spawn > 0:
		var enemy := ENEMY_SCENE.instantiate()
		enemy.global_position.y = -25
		enemy.global_position.x = randi_range(100, 700)
		$Entities.add_child(enemy)
		enemies_to_spawn -= 1
		


func _on_player_change_score(value: int) -> void:
	score += value


func _on_player_hitpoints_changed(value: int) -> void:
	if value == 0:
		$GUI/GameOver.visible = true
	
	%HeartIndicator.visible = value >= 1
	%HeartIndicator2.visible = value >= 2
	%HeartIndicator3.visible = value >= 3


func _on_title_screen_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gui/title_screen.tscn")
