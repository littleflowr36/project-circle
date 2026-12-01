class_name Playerstatestateidle extends Playerstate



func _init() -> void:
	pass
	#加入其他实例状态的影响

func enter() ->void:
	pass
	#接入外界的信号,such as animation

func exit() ->void:
	pass
	#发出信号

func handle_input(event:InputEvent)->Playerstate:
	if event.is_action_pressed("jump"):
		return jump
	return next_state
	
	#输入处理


func process(_delta: float) -> Playerstate:
	if player.direction.x !=0:
		return run
	return next_state


func physics_process(_delta: float) -> Playerstate:
	if  !player.is_on_floor():
		return fall
	elif player.direction.y > 0.5:
		return crouch
	player.velocity.x=0
	return next_state
	
	
	
