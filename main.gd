extends Node
var score : int
var game_started :bool = false
var cells :int = 20
var cells_size:int = 50 
@export var snake_scene: PackedScene
var old_data : Array
var snake_data : Array
var snake : Array
var aplle = Area2D
var aplle_pos : Vector2
var aplle_x = randi_range(0,19) * cells_size
var aplle_y = randi_range(0,19) * cells_size

# Movement variables
var start_pos = Vector2(9,9)
var move_up = Vector2(0,-1)
var move_down = Vector2(0,1)
var move_right = Vector2(1,0)
var move_left = Vector2(-1,0)
var move_direction : Vector2
var can_move :bool

func _ready():
	new_game()

func new_game():
	for block in snake:
		block.queue_free()
	score = 0
	$HUD.get_node("score_label").text = "score :" + str(score)
	move_direction = move_right # The snake starts moving to the right
	can_move = true
	snake_spawn()
	spawn_aplle()
	start_game()
	$HUD/GAME_OVER.visible = false

func snake_spawn():
	old_data.clear()
	snake_data.clear()
	snake.clear()
	for i in range(3):
		# Subtracting the vector so the body extends to the left and the head starts moving right safely
		add_body(start_pos - Vector2(i,0))

func  add_body(pos):
	snake_data.append(pos)
	var snake_body = snake_scene.instantiate()
	snake_body.position = (pos * cells_size) + Vector2(0,cells_size)
	add_child(snake_body)
	snake.append(snake_body)

func _process(delta: float) -> void:
	move_snake()

func move_snake():
	if can_move:
		if  Input.is_action_just_pressed("move_up") and move_direction !=move_down :
			move_direction = move_up
			can_move = false
			if not game_started:
				start_game()
		if Input.is_action_just_pressed("move_down") and  move_direction !=move_up :
			move_direction = move_down
			can_move = false
			if not game_started:
				start_game()
		if Input.is_action_just_pressed("move_right") and  move_direction !=move_left :
			move_direction = move_right
			can_move = false
			if not game_started:
				start_game()
		if Input.is_action_just_pressed("move_left") and  move_direction !=move_right :
			move_direction = move_left
			can_move = false
			if not game_started:
				start_game()
	if game_started == true:
		pass
	else:
		if Input.is_action_just_pressed("restart"):
			new_game()
			
func start_game():
	game_started = true
	$Timer.start()

func _on_timer_timeout() -> void:
	can_move = true
	# 1. Take a copy of the old grid data before making any changes
	old_data = [] + snake_data
	
	# 2. Move the head position in memory based on the movement direction
	snake_data[0] += move_direction
	snake_data[0].x = fposmod(snake_data[0].x, cells)
	snake_data[0].y = fposmod(snake_data[0].y, cells) 
	
	# 3. Follow the leader: all other body segments take the previous positions of the segments ahead of them
	for i in range(1, len(snake_data)):
		snake_data[i] = old_data[i - 1]
	
	# 4. Check for self-collision here after all segments updated their positions to avoid false game overs
	snake_die()
	
	# 5. Check if the snake head reached the apple (based on grid coordinates)
	# Note: Apple logic calculations must align properly with the grid for this condition to trigger correctly
	if snake_data[0] == apple_grid_pos:
		score += 1
		$HUD.get_node("score_label").text = "score :" + str(score)
		# Safely add a new body segment at the last known tail position
		add_body(old_data[-1])
		move_food()
		
	# 6. Screen update: loop through the actual snake nodes and update their visual pixel positions on screen
	for i in range(len(snake)):
		snake[i].position = (snake_data[i] * cells_size) + Vector2(0, cells_size)

# Apple / Food Logic
var apple_grid_pos : Vector2 # Intermediate variable for pure grid positions

func move_food():
	var pos_not_safe :bool = true
	while pos_not_safe:
		var rand_x = randi_range(0,19)
		var rand_y = randi_range(0,19)
		var test_pos = Vector2(rand_x, rand_y)
		if not test_pos in snake_data :
			apple_grid_pos = test_pos
			pos_not_safe = false
	$Area2D.position = (apple_grid_pos * cells_size) + Vector2(0, cells_size)
		
func spawn_aplle():
	var rand_x = randi_range(0, 19)
	var rand_y = randi_range(0, 19)
	apple_grid_pos = Vector2(rand_x, rand_y)
	$Area2D.position = (apple_grid_pos * cells_size) + Vector2(0, cells_size)

# Snake death logic handled correctly without unexpected behaviors
func snake_die():
	for i in range(1, len(snake_data)):
		if snake_data[0] == snake_data[i]:
			$Timer.stop()
			game_started = false
			can_move = false
			print("Game Over! You hit yourself")
			$HUD/GAME_OVER.visible = true
			break
