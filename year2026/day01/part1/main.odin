package part1

import runner "../../../"
import "core:fmt"
import "core:strconv"
import "core:strings"

main :: proc() {
	contents := runner.read_input_file()
	occs := make(map[string]int)
	defer delete(occs)

	max_occ := 0
	max_val := ""
	res := 1

	for line in strings.split_lines_iterator(&contents) {
		occs[line] += 1
	}

	for _ in 0 ..< 3 {
		for id in occs {
			occ := occs[id] or_else 0
			if occ > max_occ {
				max_occ = occ
				max_val = id
			}
		}
		res *= strconv.parse_int(max_val, 10) or_else 1
		occs[max_val] = 0
		max_occ = 0
	}

	fmt.println("Result is", res)
}
