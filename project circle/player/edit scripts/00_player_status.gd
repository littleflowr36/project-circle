class_name Playerstate extends Node

var next_state:Playerstate
var player:Player

#region /// onready collection
@onready var run: Playerstatestaterun = %Run
@onready var idle: Playerstatestateidle = %Idle
@onready var jump: Playerstatestatejump = %Jump
@onready var fall: Playerstatestatefall = %Fall
@onready var crouch: Playerstatestatecrouch = %Crouch
@onready var slink: Playerstatestateslink = %Slink
#endregion


func _init() -> void:
	pass
	#加入其他实例状态的影响

func enter() ->void:
	pass
	#接入外界的信号

func exit() ->void:
	pass
	#发出信号

func handle_input(_event:InputEvent)->Playerstate:
	return next_state
	#输入处理


func process(_delta: float) -> Playerstate:
	return next_state


func physics_process(_delta: float) -> Playerstate:
	return next_state
	
	
