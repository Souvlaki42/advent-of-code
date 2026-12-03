package part1

import runner "../../../"
import "core:fmt"

Waypoint :: enum rune {
	RED    = 'r',
	ORANGE = 'o',
	YELLOW = 'y',
	GREEN  = 'g',
	BLUE   = 'b',
	VIOLET = 'v',
}

next_waypoint :: proc(curr: ^Waypoint) {
	switch curr^ {
	case .RED:
		curr^ = .ORANGE
		break
	case .ORANGE:
		curr^ = .YELLOW
		break
	case .YELLOW:
		curr^ = .GREEN
		break
	case .GREEN:
		curr^ = .BLUE
		break
	case .BLUE:
		curr^ = .VIOLET
		break
	case .VIOLET:
		curr^ = .RED
		break
	case:
		fmt.eprintfln("Invalid waypoint: %v", curr)
		break
	}
}

main :: proc() {
	contents := runner.read_input_file()

	curr := Waypoint.RED
	dist := 0
	res := 0

	for char in contents {
		target := cast(Waypoint)char

		for {
			next_waypoint(&curr)
			if curr == nil {
				fmt.eprintfln("Invalid waypoint: %v", curr)
				return
			}
			dist += 1

			if curr == target {
				res += dist
				dist = 0
				break
			}
		}
	}

	fmt.println("Result is", res)
}
