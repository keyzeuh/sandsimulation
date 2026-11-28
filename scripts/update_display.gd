extends Control

@onready var fps_text = $fps_text

func _process(delta: float) -> void:
	fps_text.text = "FPS : " + str(Engine.get_frames_per_second())
	pass
