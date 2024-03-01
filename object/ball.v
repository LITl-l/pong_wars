module object

import gx

@[noinit]
pub struct Ball {
pub mut:
	x f32
	y f32
pub:
	radius f32
	color  ColorType
}

pub fn new_ball(x f32, y f32, radius f32, color ColorType) Ball {
	return Ball{
		x: x
		y: y
		radius: radius
		color: color
	}
}
