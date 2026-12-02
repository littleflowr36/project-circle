class_name Playerstatestatefall extends Playerstate

@export var fall_gravity_mulitplier : float = 1.165
@export var coyote_time : float = 0.1
@export var jump_buffer_time : float = 0.1

var coyote_timer : float = 0.0
var buffer_timer : float = 0.0


func _init() -> void:
	pass
	#加入其他实例状态的影响

func enter() ->void:
	if  player.previous_state==run:
		coyote_timer=0
	else :
		coyote_timer=coyote_time
	pass
	#接入外界的信号,such as animation

func exit() ->void:
	player.gravity_mulitplier=1.0
	buffer_timer=0.0
	pass
	#发出信号

func handle_input(_event:InputEvent)->Playerstate:
	if _event.is_action_pressed( "jump" ):
		buffer_timer=jump_buffer_time
		if coyote_timer > 0:
			return jump
	return next_state
	
	#输入处理


func process(_delta: float) -> Playerstate:
	if coyote_timer > 0.0:
		coyote_timer = max(coyote_timer-_delta,0,0)
	if buffer_timer > 0:
		buffer_timer -= _delta
	return next_state


func physics_process(_delta: float) -> Playerstate:
	player.velocity.y +=player.gravity*_delta*player.gravity_mulitplier
	if player.is_on_floor():
		if buffer_timer > 0 and Input.is_action_pressed("jump"):
			return jump
		return idle
	player.velocity.x = player.direction.x * player.move_speed
	return next_state
	
	
