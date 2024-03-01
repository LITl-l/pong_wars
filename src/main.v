module main

import object
import gg
import gx
import math
import rand

const window_width = 800
const window_height = 800
const square_size = 25
const day_color = gx.rgb(51, 255, 255)
const night_color = gx.rgb(255, 153, 255)
const day_ball_color = gx.rgb(200, 255, 255)
const night_ball_color = gx.rgb(255, 0, 255)
const dx = 14
const dy = 14

struct Delta {
mut:
	dx f32
	dy f32
}

struct App {
mut:
	gg          &gg.Context = unsafe { nil }
	area        [][]object.Square
	day_ball    object.Ball
	day_delta   Delta
	night_ball  object.Ball
	night_delta Delta
}

fn main() {
	day_x, day_y := window_width / 4, window_height / 2
	night_x, night_y := window_width * 3 / 4, window_height / 2

	day_dx, day_dy := dx, dy
	night_dx, night_dy := -dx, -dy

	mut day_ball := object.new_ball(day_x, day_y, square_size / 2, object.ColorType.day)
	mut night_ball := object.new_ball(night_x, night_y, square_size / 2, object.ColorType.night)
	mut area := object.create_area(window_width, window_height, square_size)

	mut app := &App{
		area: area
		day_ball: day_ball
		day_delta: Delta{
			dx: day_dx
			dy: day_dy
		}
		night_ball: night_ball
		night_delta: Delta{
			dx: night_dx
			dy: night_dy
		}
	}

	app.gg = gg.new_context(
		window_title: 'pong_wars'
		width: window_width
		height: window_height
		bg_color: gx.black
		frame_fn: render
		event_fn: event
		user_data: app
	)
	app.gg.run()
}

fn render(mut app App) {
	app.gg.begin()
	for row in app.area {
		for square in row {
			color := if square.color == object.ColorType.day { day_color } else { night_color }
			app.gg.draw_rect_filled(square.x * square_size, square.y * square_size, square_size,
				square_size, color)
		}
	}

	app.day_delta.dx, app.day_delta.dy = update_area(app.day_ball.x, app.day_ball.y, app.day_delta.dx,
		app.day_delta.dy, object.ColorType.day, mut app.area)
	app.night_delta.dx, app.night_delta.dy = update_area(app.night_ball.x, app.night_ball.y,
		app.night_delta.dx, app.night_delta.dy, object.ColorType.night, mut app.area)

	app.day_ball.x += app.day_delta.dx
	app.day_ball.y += app.day_delta.dy
	app.night_ball.x += app.night_delta.dx
	app.night_ball.y += app.night_delta.dy

	app.gg.draw_circle_filled(app.day_ball.x, app.day_ball.y, app.day_ball.radius, day_ball_color)
	app.gg.draw_circle_filled(app.night_ball.x, app.night_ball.y, app.night_ball.radius,
		night_ball_color)
	app.gg.end()
}

fn event(e &gg.Event, mut app App) {
	if e.typ == .key_down {
		if e.key_code == gg.KeyCode.q {
			app.gg.quit()
		}
	}
}

fn update_area(x f32, y f32, dx f32, dy f32, color object.ColorType, mut area [][]object.Square) (f32, f32) {
	mut new_x, mut new_y := dx, dy
	for angle in 0 .. 8 { // 360/45=8
		rad := math.radians(angle * 45)
		check_x := x + math.cos(rad) * math.floor(square_size / 2)
		check_y := y + math.sin(rad) * math.floor(square_size / 2)
		i, j := int(check_x / square_size), int(check_y / square_size)
		if 0 <= i && i < area.len && 0 <= j && j < area[i].len {
			if area[i][j].color != color {
				area[i][j].color = color

				if math.abs(math.cos(rad)) > math.abs(math.sin(rad)) {
					new_x = -new_x
				} else {
					new_y = -new_y
				}

				new_x += rand.f32_in_range(-0.01, 0.01) or { panic(err) }
				new_y += rand.f32_in_range(-0.01, 0.01) or { panic(err) }
			}
		}
	}
	return new_x, new_y
}
