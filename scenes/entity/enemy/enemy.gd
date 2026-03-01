extends GravityEntity
class_name Enemy

func _ready() -> void:
	velocity.x = speed

func _physics_process(delta: float) -> void:
	if is_on_wall():
		velocity.x *= -1
	super._physics_process(delta)


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body is not Player:
		return
	
	body.damage()
