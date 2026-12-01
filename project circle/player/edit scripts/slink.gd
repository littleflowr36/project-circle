class_name Playerstatestateslink extends Playerstate



func _init() -> void:
	pass
	#加入其他实例状态的影响

func enter() ->void:
	player.collisioncrouch.disabled=true
	player.collisionstand.disabled=false
	#接入外界的信号,such as animation

func exit() ->void:
	player.collisioncrouch.disabled=false
	player.collisionstand.disabled=true
	pass
	#发出信号

func handle_input(_event:InputEvent)->Playerstate:
	if _event.is_action_pressed( "jump" ):
		return jump
	return next_state
	
	#输入处理


func process(_delta: float) -> Playerstate:
	if  player.direction.x == 0:
		return idle
	return next_state


func physics_process(_delta: float) -> Playerstate:
	if  !player.is_on_floor():
		return fall
		
	player.velocity.x = player.direction.x * player.move_speed*0.3
	return next_state
	
	
