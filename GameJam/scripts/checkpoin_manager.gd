extends Node

#var last_location
#var player

#func _ready():
#	player = get_parent().get_node("player")#checkpoint alınmazsa og yere taşır
#	last_location = player.global_position



var last_location: Vector2
var player: Node2D

func _ready() -> void:
	player = get_parent().get_node("player")
	last_location = player.global_position
