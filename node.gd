extends Node

var stickers: Array = []

func _ready():
	reset()
	var solved = stickers.duplicate()
	var e = make_e_perm()
	for i in range(4):
		apply_move(e)
	print(stickers == solved)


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

func make_r_perm() -> Array:
	var p: Array = range(54)
	
	var face = [15, 12, 9, 16, 13, 10, 17, 14, 11]
	for i in range(9):
		p[9 + i] = face[i]
		#up recives from front
		p[2] = 20
		p[5] = 23
		p[8] = 26
		#back recives from up
		p[51] = 2
		p[48] = 5
		p[45] = 8
		#Down recives from back
		p[29] = 51
		p[32] = 48
		p[35] = 45
		#and front recives from down
		p[20] = 29
		p[23] = 32
		p[26] = 35
	return p

func make_f_perm() -> Array:
	var p: Array = range(54)
	var face = [24, 21, 18, 25, 22, 19, 26, 23, 20]
	for i in range(9):
		p[18 + i] = face[i]
		
	return p

func make_b_perm() -> Array:
	var p: Array = range(54)
	var face = [51, 48, 45, 52, 49, 46, 53, 50, 47]
	for i in range(9):
		p[45 + i] = face[i]
		
	return p

func make_l_perm() -> Array:
	var p: Array = range(54)
	var face = [42, 39, 36, 43, 40, 37, 44, 41, 38]
	for i in range(9):
		p[36 + i] = face[i]
		
	return p 

func make_d_perm() -> Array:
	var p: Array = range(54)
	var face = [33, 30, 27, 34, 31, 28, 35, 32, 29]
	for i in range(9):
		p[27 + i] = face[i]
		
	return p 
 
func invert(p: Array) -> Array:
	var inv: Array = range(54)
	for i in range(54):
		inv[p[i]] = i
	return inv

func make_m_perm() -> Array:
	var p: Array = range(54)

	for i in range(3):
		var offset = i * 3

		var up = 1 + offset
		var front = 19 + offset
		var down = 28 + offset
		var back = 52 - offset

		p[up] = back
		p[front] = up
		p[down] = front
		p[back] = down

	return p
#okey this did not work, will fix tmr ig, idk why middle move is weird I will see. as of now the test is false.

func make_e_perm() -> Array:
	var p: Array = range(54)

	for i in range(3):
		var offset = i + 9

		var front = 21 + offset
		var right = 12 + offset
		var back = 48 - offset
		var left = 39 + offset

		p[front] = left
		p[right] = front
		p[back] = right
		p[left] = back
		
	return p
