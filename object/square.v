module object

import gx

@[noinit]
pub struct Square {
pub:
	x int
	y int
pub mut:
	color gx.Color
}

pub fn new_square(x int, y int, color gx.Color) !Square {
	return Square{
		x: x
		y: y
		color: color
	}
}
