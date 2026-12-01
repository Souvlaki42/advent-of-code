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

	min_occ := 1000
	min_val := 1000
	res := 1

	for line in strings.split_lines_iterator(&it) {
		id, _ := strconv.parse_int(line, 10)
		occs[id] += 1
	}

	for _ in 0 ..< 3 {
		for id in occs {
			occ := occs[id] or_else 0
			if occ <= min_occ {
				min_occ = occ
				min_val = id
			}
		}
		res *= min_val
		occs[min_val] = 1000
		min_occ = 1000
		min_val = 1000
	}

	fmt.println("Result is", res)
}
