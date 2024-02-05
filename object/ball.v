module object

import gx

@[noinit]
pub struct Ball {
pub mut:
	x int
	y int
pub:
	radius int
	color  gx.Color
}

pub fn new_ball(x int, y int, radius int, color gx.Color) !Ball {
	return Ball{
		x: x
		y: y
		radius: radius
		color: color
	}
}
