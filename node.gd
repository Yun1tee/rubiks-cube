extends Node

var stickers: Array = []

func _ready():
	reset()
	var u = make_u_perm()
	apply_move(u)
	print(stickers)

func reset():
	stickers = []
	for face in range(6):
		for i in range(9):
			stickers.append(face * 9 + i)

func apply_move(perm: Array):
	var old = stickers.duplicate()
	for i in range(54):
		stickers[i] = old[perm[i]]

func make_u_perm() -> Array:
	var p: Array = range(54)

	var face = [6, 3, 0, 7, 4, 1, 8, 5, 2]
	for i in range(9):
		p[i] = face[i]
	for i in range(3):
		p[9 + i] = 45 + i
		p[45 + i] = 36 + i
		p[36 + i] = 18 + i
		p[18 + i] = 9 + i
	return p
