class_name Player extends CharacterBody2D
	
#region ///player animation
@onready var collisionstand: CollisionShape2D = $Collisionstand
@onready var collisioncrouch: CollisionShape2D = $Collisioncrouch
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var platform_raycast: RayCast2D = $PlatformRaycast

#endregion

#region ///machine variables
var states:Array[Playerstate]
var current_state:Playerstate:
	get:return states.front()
var previous_state:Playerstate:
	get:return states[1]
#endregion



#region ///export variables
@export var move_speed:float=150
#endregion

#region ///standard variables
var direction:Vector2=Vector2.ZERO
var gravity:float=980
var gravity_mulitplier : float = 1
#endregion
func _ready() -> void:
	initialize_states()
	velocity=direction


func _process(_delta: float) -> void:
	update_direction()
	change_state(current_state.process(_delta))
	pass
	
	
func _unhandled_input(event: InputEvent) -> void:
	change_state(current_state.handle_input(event))

func _physics_process(_delta: float) -> void:
	move_and_slide()
	change_state(current_state.physics_process(_delta))


func initialize_states() ->void:
	states=[]
	for c in $Machine_variables.get_children():
		if c is Playerstate:
			states.append(c)
			c.player=self
	
	if states.size()==0:
		return
	change_state(current_state)
	update_direction()
	$Label.text=current_state.name
	for state in  states:
		state._init()
	print(20)


func change_state(new_state=Playerstate)->void:
	if new_state==null or new_state==current_state:
		return 
	if current_state:
		current_state.exit()
	
	states.push_front(new_state)
	current_state.enter()
	states.resize(3)
	$Label.text=current_state.name
	
func update_direction()->void:
	var x_axis=Input.get_axis("left","right")
	var y_axis=Input.get_axis("up","down")
	direction=Vector2(x_axis,y_axis)
	
	
	
	
