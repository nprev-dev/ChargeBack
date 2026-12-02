extends Control

func _on_play_button_pressed():
	$PlayButton.hide()
	$Controls.show()
	var seconds = 8
	while seconds > 0:
		$Controls/Countdown.text = "MATCH STARTS IN " + str(seconds)
		await get_tree().create_timer(1).timeout
		seconds -= 1
	get_tree().change_scene_to_file("res://node_2d.tscn")
