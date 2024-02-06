module main

import ui
import object
import gx

const width = 800
const height = 800
const square_size = 25
const day_color = gx.rgb(51, 255, 255)
const night_color = gx.rgb(255, 153, 255)
const day_ball_color = gx.rgb(200, 255, 255)
const night_ball_color = gx.rgb(255, 0, 255)
const dx = 14
const dy = 14

fn create_area() {
	mut squares := [][]object.Square{}
	for i in 0 .. int(width / square_size) {
		mut row := []object.Square{}
		for j in 0 .. int(height / square_size) {
			color := if i < width / square_size / 2 { day_color } else { night_color }
			row << object.new_square(i, j, color)!
		}
		squares << row
	}
	return squares
}

struct App {
mut:
	window &ui.Window
}

fn main() {
	mut day_ball := object.new_ball(1, 1, 10, day_ball_color)!
	mut night_ball := object.new_ball(1, 1, 10, night_ball_color)!

	mut app := &App{
		window: unsafe { nil }
	}
	app.window = ui.window(
		width: 100
		height: 100
		title: 'Pong Wars'
		mode: .resizable
		children: []
	)
	ui.run(app.window)
}
