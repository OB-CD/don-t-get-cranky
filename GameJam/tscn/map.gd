extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")

func _on_stair_down_body_entered(body: Node2D) -> void:
	$fake_stair.rotation_degrees = 90 #godot nasıl bir nedense derece kullanmıyor
	$fake_stair.scale.x = 1.5

func _on_stair_up_body_entered(body: Node2D) -> void:
	$fake_stair_up.position.y = 1150
	$spike_cover.hide()

func _on_normal_jump_body_entered(body: Node2D) -> void:
	player.velocity.y -= 1500
	print(body)

func _on_secret_body_entered(body: Node2D) -> void:
	$TileMapLayer/secret.hide()

func _on_spike_body_entered(body: Node2D) -> void:
	if body == player:
		body.dead = true

func _on_spike_trigger_body_entered(body: Node2D) -> void:
	$Spike.position.x = -2700

func _on_floor_trigger_body_entered(body: Node2D) -> void:
	$floor.position.x -= 400

func _on_super_jump_body_entered(body: Node2D) -> void:
	player.velocity.y -= 3000


func _on_star_body_entered(body: Node2D) -> void:
	if body == player:
		body.position.x = -3000
