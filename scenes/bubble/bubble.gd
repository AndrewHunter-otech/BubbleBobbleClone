extends Area2D
class_name Bubble

var FRUIT_SCENE := load("res://scenes/entity/fruit/fruit.tscn")
const POP_SCENE := preload("res://scenes/effects/pop.tscn")

@export var speed := Vector2(350.0, 100.0)
@export var pop_y_value := -50.0

var direction := 1
var floating_up := false
var float_up_on_release := false
var max_height := 0.0

var holding: Node = null

func _ready() -> void:
	$AnimatedSprite2D.play("default")
	max_height = randi_range(25, 100)

func _physics_process(delta: float) -> void:
	var movement := Vector2.ZERO
	
	if floating_up:
		if position.y > max_height:
			movement.y -= speed.y
	else:
		movement.x += speed.x * direction
	
	movement *= delta
	
	position += movement
	
	if float_up_on_release and !Input.is_action_pressed("shoot"):
		floating_up = true
	
	if position.y <= pop_y_value:
		pop()

func pop(natural: bool = false) -> void:
	if holding:
		if natural:
			holding.global_position = global_position
			add_sibling.call_deferred(holding)
		else:
			print(FRUIT_SCENE)
			var fruit = FRUIT_SCENE.instantiate()
			fruit.global_position = global_position
			add_sibling.call_deferred(fruit)
			holding.queue_free()
		holding = null

	var pop_effect := POP_SCENE.instantiate()
	pop_effect.global_position = global_position
	add_sibling(pop_effect)
	queue_free()

func _on_spawn_timer_timeout() -> void:
	float_up_on_release = true


func _on_hold_timer_timeout() -> void:
	floating_up = true


func _on_body_entered(body: Node2D) -> void:
	if body is Player and $SpawnTimer.is_stopped():
		pop()

	if body is not Enemy or holding != null:
		return
	
	floating_up = true
	holding = body
	$AnimatedSprite2D.play("trap_normal")
	
	body.get_parent().remove_child(body)


func _on_natural_pop_timer_timeout() -> void:
	pop(true)
