package part2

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

waypoint_distance :: proc(start: Waypoint, end: Waypoint) -> int {
	curr := start
	dist := 0
	for {
		next_waypoint(&curr)
		dist += 1
		if curr == end do break
	}
	return dist
}

furthest_waypoint_index :: proc(waypoints: []Waypoint, pos: Waypoint) -> int {
	max := 0
	id := 0
	dist := 0
	for i in 0 ..< len(waypoints) {
		dist = waypoint_distance(pos, waypoints[i])
		if dist > max {
			max = dist
			id = i
		}
	}

	return id
}

main :: proc() {
	contents := runner.read_input_file()
	instructions := make([dynamic]Waypoint)
	defer delete(instructions)

	for char in contents {
		append(&instructions, cast(Waypoint)char)
	}

	curr := Waypoint.RED
	dist := 0
	res := 0

	for len(instructions) > 0 {
		furthest := furthest_waypoint_index(instructions[:], curr)
		target := instructions[furthest]
		unordered_remove(&instructions, furthest)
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
