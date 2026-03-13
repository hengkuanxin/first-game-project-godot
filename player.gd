extends Area2D
signal hit

@export var speed = 400 # of player, in pixels per second
var screen_size # game window size

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# handle movement inputs
	var velocity = Vector2.ZERO # player's movement vector
	
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -=1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
		
	# Control Animation
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed # ensure consistent speed in all directions
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
	
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size) # ensure position stays within the screen.
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0 # flips horizontal if move left
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0 # flips vertical if move down

func _on_body_entered(_body: Node2D) -> void:
	hide() # player disappears after being hit
	hit.emit()
	
	$CollisionShape2D.set_deferred("disabled", true) # disable collision after getting hit

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false # enable collision
	
