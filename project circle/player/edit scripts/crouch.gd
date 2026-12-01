class_name Playerstatestatecrouch extends Playerstate

@export var deceleration_rate : float = 10.0

func _init() -> void:
	pass
	#加入其他实例状态的影响

func enter() ->void:
	player.collisioncrouch.disabled=true
	player.collisionstand.disabled=false
	pass
	#接入外界的信号,such as animation

func exit() ->void:
	player.collisioncrouch.disabled=false
	player.collisionstand.disabled=true
	#发出信号

func handle_input(event:InputEvent)->Playerstate:
	if event.is_action_pressed("jump"):
		if player.platform_raycast.is_colliding()==true:
			player.global_position.y += 10
			return fall
		return jump
	#if event.is_action_pressed("down"):
	
	if  event.is_action_pressed("left") or event.is_action_pressed("right"):
		return slink
	return next_state
	
	#输入处理


func process(_delta: float) -> Playerstate:
	if player.direction.y<=0.5:
		return idle
	return next_state


func physics_process(_delta: float) -> Playerstate:
	if  !player.is_on_floor():
		return fall
	player.velocity.x -= player.velocity.x * deceleration_rate * _delta
	#friction direction
	return next_state
	
	
	
