extends Area2D

var red_score = 0

func _on_body_entered(body):
	if body.name == "Ball":
		var score_label = get_node("../CanvasLayer/ScoreLabel")
		var blue_score = get_node("../Left goal").blue_score

		red_score += 1
		score_label.text = str(red_score) + " - " + str(blue_score)

		body.hide()
		body.linear_velocity = Vector2(0, 0)
		get_node("../AnimationPlayer").play("goal")
		$Confetti.emitting = true

		await get_tree().create_timer(1.3).timeout

		body.position = Vector2(571, 325)
		get_node("../Blue Player").position = Vector2(877, 353)
		get_node("../Red Player").position = Vector2(292, 347)
		
		get_node("../Blue Player").charged = false
		get_node("../Red Player").charged = false
		body.bounced = false
		
		body.show()
