package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:time"


run_solution :: proc(solution_file: string) -> (err: os.Error) {
	r, w := os.pipe() or_return
	defer os.close(r)

	p: os.Process; {
		defer os.close(w)

		p = os.process_start(
			{command = {"odin", "run", solution_file, "-file"}, stdout = w},
		) or_return
	}

	output := os.read_entire_file(r, context.temp_allocator) or_return

	_ = os.process_wait(p) or_return

	fmt.print(string(output))
	return
}

read_input_file :: proc(allocator := context.temp_allocator, loc := #caller_location) -> string {
	input_path := strings.concatenate({os.dir(loc.file_path), "/../input.txt"}, allocator)
	defer delete(input_path, allocator)

	data, err := os.read_entire_file(input_path, allocator)
	if err != nil {
		fmt.eprintfln("❌ Missing input file for %s", loc.file_path)
		return ""
	}
	defer delete(data, allocator)

	return strings.clone(string(data), allocator)
}

// To add a year, create a new folder named year + the year you want.
// To add a day, copy a day's folder, and rename it.

// Just run `odin run . -- <year> <day> <part>`.
main :: proc() {
	if len(os.args) < 4 {
		fmt.eprintln("Usage: odin run . -- <year> <day> <part>")
		return
	}

	year := os.args[1]
	day := os.args[2]
	part := os.args[3]

	code_file := strings.concatenate(
		[]string{"year", year, "/day", day, "/part", part, "/main.odin"},
		context.temp_allocator,
	)

	if !os.exists(code_file) {
		fmt.println("❌ Solution not found")
		return
	}

	fmt.printfln("🎄 Running Year %s Day %s Part %s...", year, day, part)

	start := time.tick_now()
	if run_solution(code_file) != nil {
		fmt.eprintln("❌ Failed to execution", code_file)
	}
	elapsed := time.tick_since(start)
	ns := time.duration_nanoseconds(elapsed)

	seconds := ns / 1_000_000_000
	millis := (ns / 1_000_000) % 1_000

	fmt.printf("🎁 Finished in %d.%03ds\n", seconds, millis)
}
