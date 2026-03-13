extends Node

@export var mob_scene: PackedScene
var score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#new_game()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func game_over():
	print("Game Over!")
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()

func new_game():
	print("Game Starting...")
	get_tree().call_group("mobs", "queue_free") # remove all nodes of group "mobs"
	score = 0;
	
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	$Music.play()
	$Music.play()
	print("Game Started!")

func _on_mob_timer_timeout() -> void:
	print("Spawning New Mob...")
	# Create a new mob instance every fixed period
	var mob = mob_scene.instantiate()
	
	# Choose random location on Path2D
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	# Choose direction perpendicular to path direction
	var direction = mob_spawn_location.rotation + PI / 2
	direction += randf_range(-PI/4, PI/4) # Add randomness to direction
	
	# Choose random velocity
	var velocity = Vector2(randf_range(150.0,250.0), 0.0)
	
	# Set mob behaviour
	mob.position = mob_spawn_location.position # set mob position
	mob.rotation = direction # set mob rotation
	mob.linear_velocity = velocity.rotated(direction) # set mob velocity
	
	# Spawn mob
	add_child(mob)
	print("New Mob Spawned!")

func _on_score_timer_timeout() -> void:
	score += 1 # add a point every fixed period
	$HUD.update_score(score)
	print("Score +1")

func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()
