extends TileMap

const speed = 400
const ground_width = 2590

func _process(delta: float) -> void:
	position.x -= speed * delta
	
	if position.x <= -ground_width:
		position.x = -606
