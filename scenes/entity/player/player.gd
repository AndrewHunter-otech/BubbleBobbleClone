extends GravityEntity
class_name Player

const BUBBLE_SCENE := preload("res://scenes/bubble/bubble.tscn")

@export var jump_velocity := 1000.0

var invincible := false

signal change_score(value: int)
signal hitpoints_changed(value: int)

var hitpoints := 3:
	set(new_value):
		if new_value < 0:
			return

		hitpoints = new_value
		hitpoints_changed.emit(hitpoints)
		
		

func _ready() -> void:
	pass
 
func _physics_process(delta: float) -> void:
	if hitpoints <= 0:
		animated_sprite.play("fall")
		return
		
	var movement := Input.get_axis("move_left", "move_right")
	movement *= speed

	var anim := "default"
	if movement != 0:
		anim = "run"
	
	if Input.is_action_just_pressed("shoot"):
		var bubble: Bubble = BUBBLE_SCENE.instantiate()
		bubble.global_position = $ShootLocation.global_position
		bubble.direction = direction
		
		$"..".add_child(bubble)
	
	if Input.is_action_pressed("shoot"):
		anim = "blow"
		movement = 0
	else:
		if is_on_floor() and Input.is_action_pressed("jump"):
			velocity.y = -jump_velocity
		if !is_on_floor():
			anim = "jump"

	velocity.x = movement

	animated_sprite.play(anim)

	super._physics_process(delta)

func damage():
	if invincible:
		return
	become_invincible()
	hitpoints -= 1

func become_invincible():
	$InvincibilityTimer.start()
	$FlashTimer.start()
	animated_sprite.visible = false
	invincible = true

func _on_flash_timer_timeout() -> void:
	if invincible:
		animated_sprite.visible = !animated_sprite.visible
	if hitpoints <= 0:
		animated_sprite.visible = true


func _on_invincibility_timer_timeout() -> void:
	invincible = false
	animated_sprite.visible = true
	
