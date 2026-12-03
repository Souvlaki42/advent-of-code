package part1

import runner "../../../"
import "core:fmt"
import "core:slice"
import "core:strings"

Tree :: [2]int
Square :: [4]Tree

main :: proc() {
	contents := runner.read_input_file()
	y := 0
	res := 0

	forest := make([dynamic]Tree)
	defer delete(forest)

	squares := make([dynamic]Square)
	defer delete(squares)

	for line in strings.split_lines_iterator(&contents) {
		for char, x in line {
			if char == '#' {
				append(&forest, Tree{x, y})
			}
		}
		y += 1
	}

	for tree in forest {
		for offset in 0 ..< y {
			square := Square{}
			square[0] = Tree{tree.x, tree.y}
			topRight := Tree{tree.x + offset, tree.y}
			if !slice.contains(forest[:], topRight) do continue
			if slice.contains(square[:], topRight) do continue
			square[1] = topRight

			botLeft := Tree{tree.x, tree.y + offset}
			if !slice.contains(forest[:], botLeft) do continue
			if slice.contains(square[:], botLeft) do continue
			square[2] = botLeft

			botRight := Tree{tree.x + offset, tree.y + offset}
			if !slice.contains(forest[:], botRight) do continue
			if slice.contains(square[:], botRight) do continue
			square[3] = botRight

			if slice.contains(squares[:], square) do continue
			append(&squares, square)
			res += 1
		}
	}

	fmt.println("Result is", res)
}
