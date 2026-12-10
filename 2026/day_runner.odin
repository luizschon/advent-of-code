package aoc2026

import "core:fmt"
import "core:os"
import "core:time"

run :: proc() {
	for sol, i in solutions {
		if i != 0 {
			fmt.println()
		}

		// Read input file.
		data, err := os.read_entire_file(sol.input_file, context.allocator)
		if err != nil {
			fmt.printfln("Error: failed to read day %02d input (%s)", sol.day, sol.input_file)
			break
		}
		defer delete(data)
		input := string(data)

		fmt.printfln("┌ Day %02d", sol.day)

		// Run part 1
		start := time.now()
		result := sol.part_1(input)
		elapsed := time.since(start)
		fmt.printfln("├── Part 1: %d\t(elapsed time: %v)", result, elapsed)

		// Run part 2
		start = time.now()
		elapsed = time.since(start)
		result = sol.part_2(input)
		fmt.printfln("└── Part 2: %d\t(elapsed time: %v)", result, elapsed)
	}
}
