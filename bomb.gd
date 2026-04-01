extends Area2D

func _on_body_entered(body: Node2D):
	if body.name == "player":
		fim_de_jogo() 
		
func fim_de_jogo():
	print("Acabou")
	get_parent().game_over()
