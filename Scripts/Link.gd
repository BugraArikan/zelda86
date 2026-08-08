extends CharacterBody2D

@export var speed = 60
@onready var Anim = $AnimationPlayer
var dir = "Down"

@export var sword: PackedScene

var dmg = 50
var ammo = 5

var playerState = state.IDLE

enum state {IDLE, ATTACKLEFT, ATTACKRİGHT, ATTACKUP, ATTACKDOWN}

func handleInput():
	var moveDir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = speed * moveDir

func animationState():
	match(playerState):
		playerState.IDLE:
			Anim.play("idle")
		state.ATTACKLEFT:
			Anim.play()

func hurt():
	$HUD/hpBAR.value -= 0.5
	if $HUD/hpBAR.value == 0:
		get_tree().reload_current_scene()


func updateAni():
	if velocity.length() == 0:
		$AnimationPlayer.stop()
	else:
		var dir = "Up"
		$HandPos.rotation_degrees = 90
		if velocity.x > 0:
			dir = "Right"
			$HandPos.rotation_degrees = 0
		elif velocity.x < 0:
			dir = "Left"
			$HandPos.rotation_degrees = 180
		elif velocity.y < 0:
			dir = "Down"
			$HandPos.rotation_degrees = -90
		$AnimationPlayer.play("walk" + dir)

func shoot():
	var s = sword.instantiate()
	add_child(s)
	s.setDamage(dmg)
	s.transform = $HandPos.transform
	s.global

func _process(delta):
	if Input.is_action_just_pressed("attack"):
		if ammo > 0:
			ammo = ammo - 1
			shoot()

func _physics_process(delta):
	handleInput()
	updateAni()
	move_and_slide()
