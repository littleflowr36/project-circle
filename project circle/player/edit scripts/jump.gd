class_name Playerstatestatejump extends Playerstate
@export var jump_velocity:float=-450

func _init() -> void:
	pass
	#加入其他实例状态的影响

func enter() ->void:
	player.velocity.y=jump_velocity
	pass
	#接入外界的信号,such as animation

func exit() ->void:
	pass
	#发出信号

func handle_input(_event:InputEvent)->Playerstate:
	if _event.is_action_released("jump")and player.velocity.y<0: 
		player.velocity.y *= 0.5
		return fall
	return next_state
	#输入处理


func process(_delta: float) -> Playerstate:
	set_jump_frame()
	return next_state
	


func physics_process(_delta: float) -> Playerstate:
	if player.is_on_floor():
		return idle
	elif  player.velocity.y>=0:
		return fall
	player.velocity.x = player.direction.x * player.move_speed
	
	return next_state


func set_jump_frame()->void:
	var  _frame:float=remap(player.velocity.y,-jump_velocity,0.0,0.0,0.5)
