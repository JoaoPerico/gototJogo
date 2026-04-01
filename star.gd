extends Area2D

func _on_body_entered(body: Node2D):
	if body.name == "player":
		get_parent().add_points()
		reposicionar ()


func reposicionar():
	var x = randf_range(0, 700)
	var y = randf_range(0 ,350)
	position = Vector2(x, y)
