extends CharacterBody2D
class_name GravityEntity

@export var animated_sprite: AnimatedSprite2D

@export var speed := 300.0
@export var gravity := 50.0
@export var direction := 1
@export var size := 25

func _ready() -> void:
	pass
 
func _physics_process(_delta: float) -> void:
	if velocity.x < 0:
		direction = -1
	elif velocity.x > 0:
		direction = 1

	animated_sprite.flip_h = direction < 0

	velocity.y += gravity
	move_and_slide()

	if position.y > get_viewport().get_visible_rect().size.y + size:
		position.y = -size
