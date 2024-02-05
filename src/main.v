import ui
import object
import gx

struct App {
mut:
	window &ui.Window
}

fn main() {
	mut a := object.new_ball(1, 1, 10, gx.white)!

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
