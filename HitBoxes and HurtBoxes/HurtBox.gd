extends Area2D

#export(bool) var show_hit = true

const HitEffect = preload("res://Effects/HitEffect.tscn")

#func _on_HurtBox_area_entered(area):
#	if show_hit: 
#		var effect  = HitEffect.instance()
#		var main = get_tree().current_scene
#		main.add_child(effect)
#	#	effect.global_position = global_position - Vector2(0,8)
#		effect.global_position = global_position

var invincible = false setget set_invincible

onready var timer = $Timer
onready var collisionShape = $CollisionShape2D

signal invincibility_started
signal invincibility_ended

func set_invincible(value):
	invincible = value
	if invincible == true:
		emit_signal("invincibility_started")
	else:
		emit_signal("invincibility_ended")
		
func start_invincibility(duration):
	self.invincible = true
	timer.start(duration)

func create_hit_effect():
	var effect  = HitEffect.instance()
	var main = get_tree().current_scene
	main.add_child(effect)
	effect.global_position = global_position


func _on_Timer_timeout():
	self.invincible = false
	# call 'self' here because setget in activate if call 'self'

func _on_HurtBox_invincibility_started():
#	monitorable = false
#	set_deferred("monitorable", false)
#	set_deferred ("monitoring", false)
	collisionShape.set_deferred("disabled", true)


func _on_HurtBox_invincibility_ended():
#	monitorable = true
#	monitoring = true
	collisionShape.disabled = false
