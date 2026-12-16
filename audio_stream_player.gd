extends AudioStreamPlayer

@export var turn_sound_player: AudioStreamPlayer
@export var pitch_jitter: float = .0
@export var turn_duration: float = .2

var _is_turning: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if _is_turning:
		return
	if event.is_action_pressed("make_r_perm"):
			_play_turn_sound()


func _play_turn_sound() -> void:
	if turn_sound_player == null or turn_sound_player.stream == null:
		return
	turn_sound_player.pitch_scale = randf_range(1.0 - pitch_jitter, 1.0 + pitch_jitter)
	turn_sound_player.play()
