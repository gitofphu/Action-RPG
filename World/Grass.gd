extends Node2D

#func _process(delta):
#	if Input.is_action_just_pressed("attack"):
#		var GrassEffect = load("res://Effects/GrassEffect.tscn")
#		var grassEffect = GrassEffect.instance()
#
#		var world = get_tree().current_scene
#		world.add_child(grassEffect)
#		# add grassEffect to root scene
#
#		grassEffect.global_position = global_position
#		# global position of this grass
#
#		queue_free()
#		# free this node from queue or destroy it

const GrassEffect = preload("res://Effects/GrassEffect.tscn")

func create_grass_effect():
#		var GrassEffect = load("res://Effects/GrassEffect.tscn")
		var grassEffect = GrassEffect.instance()
#		var world = get_tree().current_scene
#		world.add_child(grassEffect)
		get_parent().add_child(grassEffect)
		grassEffect.global_position = global_position



func _on_HurtBox_area_entered(area):
	create_grass_effect()
	queue_free()
