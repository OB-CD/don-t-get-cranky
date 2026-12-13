extends Area2D

@onready var checkpoint_manager = get_parent().get_node("checkpointManager")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		checkpoint_manager.last_location = $respawn_point.global_position
