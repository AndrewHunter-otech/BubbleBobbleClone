extends GravityEntity
class_name Fruit

const EXPLOSION_SCENE := preload("res://scenes/effects/explosion.tscn")

var score := 100
const SPRITES := ["apple", "raspberry", "lemon"]

func _ready() -> void:
	var index := randi_range(0, 2)
	animated_sprite.play(SPRITES[index])
	score += index * 50
	


func _on_collection_area_body_entered(body: Node2D) -> void:
	if body is not Player:
		return
	
	var explosion := EXPLOSION_SCENE.instantiate()
	explosion.global_position = global_position
	$"..".add_child(explosion)
	
	(body as Player).change_score.emit(score)
	
	queue_free()
