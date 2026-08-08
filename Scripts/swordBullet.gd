extends Area2D

var speed = 100
var damage

func _physics_process(delta):
	position += transform.x * speed * delta

func setDamage(dmg):
	damage = dmg


func _on_timer_timeout():
	queue_free()



func _on_body_entered(body):
	if body.is_in_group("enemy"):
		body.dealDamage(damage)
