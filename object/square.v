module object

@[noinit]
pub struct Square {
pub:
	x f32
	y f32
pub mut:
	color ColorType
}

fn new_square(x f32, y f32, c ColorType) Square {
	return Square{
		x: x
		y: y
		color: c
	}
}

pub fn create_area(width f32, height f32, square_size f32) [][]Square {
	mut squares := [][]Square{}
	for y in 0 .. int(height / square_size) {
		mut row := []Square{}
		for x in 0 .. int(width / square_size) {
			color := if x < width / square_size / 2 { ColorType.day } else { ColorType.night }
			row << new_square(x, y, color)
		}
		squares << row
	}
	return squares
}
