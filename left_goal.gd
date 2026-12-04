extends Area2D

var blue_score = 0

func _on_body_entered(body):
	if body.name == "Ball":
		var score_label = get_node("../CanvasLayer/ScoreLabel")
		var red_score = get_node("../Right goal").red_score

		blue_score += 1
		score_label.text = str(red_score) + " - " + str(blue_score)

		body.hide()
		body.linear_velocity = Vector2(0, 0)
		get_node("../AnimationPlayer").play("goal")
		$Confetti.emitting = true
		get_node("../GoalVoice").play()

		await get_tree().create_timer(2.5).timeout

		if blue_score == 2:
			get_node("../Blue Player").frozen = true
			get_node("../Red Player").frozen = true
			get_node("../CanvasLayer/WinScreen/WinText").text = "BLUE WON"
			get_node("../CanvasLayer/WinScreen").show()
			await get_tree().create_timer(3).timeout
			get_tree().change_scene_to_file("res://main_menu.tscn")
			return

		body.position = Vector2(571, 325)
		get_node("../Blue Player").position = Vector2(877, 353)
		get_node("../Red Player").position = Vector2(292, 347)
		
		get_node("../Blue Player").charged = false
		get_node("../Red Player").charged = false
		body.bounced = false
		
		body.show()
		get_node("../Blue Player").frozen = true
		get_node("../Red Player").frozen = true

		await get_tree().create_timer(2).timeout

		get_node("../Blue Player").frozen = false
		get_node("../Red Player").frozen = false
		get_node("../Whistle").play()
