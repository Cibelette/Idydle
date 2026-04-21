extends Node

# GameState manages the overall state of the game, including starting, pausing, and ending the game.

var is_paused: bool = false
var is_game_over: bool = false

func _ready():
    # Initialize game state
    pass

func start_game():
    is_paused = false
    is_game_over = false
    # Additional logic to start the game

func pause_game():
    is_paused = true
    # Additional logic to pause the game

func resume_game():
    is_paused = false
    # Additional logic to resume the game

func end_game():
    is_game_over = true
    # Additional logic to handle game over state

func is_game_active() -> bool:
    return not is_paused and not is_game_over