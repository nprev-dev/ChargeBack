extends Control

func _ready():
	$LobbyMusic.play(18)

func _on_play_button_pressed():
	$PlayButton.hide()
	$ControlsButton.hide()
	$Controls.show()
	$Controls/Countdown.show()
	$Controls/BackButton.hide()
	var seconds = 8
	while seconds > 0:
		$Controls/Countdown.text = "MATCH STARTS IN " + str(seconds)
		await get_tree().create_timer(1).timeout
		seconds -= 1
	get_tree().change_scene_to_file("res://node_2d.tscn")

func _on_controls_button_pressed():
	$PlayButton.hide()
	$ControlsButton.hide()
	$Controls.show()
	$Controls/Countdown.hide()
	$Controls/BackButton.show()

func _on_back_button_pressed():
	$Controls.hide()
	$PlayButton.show()
	$ControlsButton.show()
