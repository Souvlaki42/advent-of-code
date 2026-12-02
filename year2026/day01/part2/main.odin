package part2

import runner "../../../"
import "core:fmt"
import "core:strconv"
import "core:strings"

main :: proc() {
	contents := runner.read_input_file()
	occs := make(map[string]int)
	defer delete(occs)

	min_occ := 1000
	min_val := ""
	res := 1

	for line in strings.split_lines_iterator(&contents) {
		occs[line] += 1
	}

	for _ in 0 ..< 3 {
		for id in occs {
			occ := occs[id] or_else 0
			if occ <= min_occ {
				min_occ = occ
				min_val = id
			}
		}
		res *= strconv.parse_int(min_val, 10) or_else 1
		occs[min_val] = 1000
		min_occ = 1000
	}

	fmt.println("Result is", res)
}
