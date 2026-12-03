package part2

import runner "../../../"
import "core:fmt"
import "core:slice"
import "core:strings"

Position :: [2]int
Quad :: [4]Position

// TODO: this part is broken
main :: proc() {
	contents := runner.read_input_file()
	y := 0
	res := 0

	forest := make([dynamic]Position)
	defer delete(forest)

	squares := make([dynamic]Quad)
	defer delete(squares)

	for line in strings.split_lines_iterator(&contents) {
		for char, x in line {
			if char == '#' {
				append(&forest, Position{x, y})
			}
		}
		y += 1
	}

	find_quad :: proc(items: []Position, pos: Position, offset: Quad) -> Quad {
		square := Quad{}
		for i in 0 ..< 4 {
			new_pos := pos + offset[i]
			if !slice.contains(items[:], new_pos) do continue
			if slice.contains(square[:], new_pos) do continue
			square[i] = new_pos
		}

		return square
	}

	for tree in forest {
		for offset in 0 ..< y {
			square := find_quad(
				forest[:],
				tree,
				{{0, 0}, {offset, 0}, {0, offset}, {offset, offset}},
			)
			if slice.contains(squares[:], square) do continue
			append(&squares, square)
			res += 1

			for offset2 in 0 ..< y {
				square := find_quad(
					forest[:],
					tree,
					{{offset2, 0}, {offset, offset2}, {0, -offset2}, {offset2, offset}},
				)
				if slice.contains(squares[:], square) do continue
				append(&squares, square)
				res += 1
			}
		}
	}

	fmt.println("Result is", res)
}
