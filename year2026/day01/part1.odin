package day01

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		// could not read file
		return
	}
	defer delete(data, context.allocator)

	it := string(data)

	occs := make(map[int]int)
	defer delete(occs)

	max_occ := 0
	max_val := 0
	res := 1

	for line in strings.split_lines_iterator(&it) {
		id, _ := strconv.parse_int(line, 10)
		occs[id] += 1
	}

	for _ in 0 ..< 3 {
		for id in occs {
			occ := occs[id] or_else 0
			if occ > max_occ {
				max_occ = occ
				max_val = id
			}
		}
		occs[max_val] = 0
		res *= max_val
		max_occ = 0
		max_val = 0
	}

	fmt.println("Result is", res)
}
