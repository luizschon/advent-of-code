package aoc2026

import "core:fmt"
import "core:log"
import "core:os"
import "core:time"

run :: proc(days: Day_Set) {
	for sol, i in solutions {
		if days != {} && sol.day not_in days {
			continue
		}

		if i != 0 {
			fmt.println()
		}

		// Read input file.
		data, err := os.read_entire_file(sol.input_file, context.allocator)
		if err != nil {
			log.errorf("failed to read day %02d input (%s)", sol.day, err)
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
		result = sol.part_2(input)
		elapsed = time.since(start)
		fmt.printfln("└── Part 2: %d\t(elapsed time: %v)", result, elapsed)
	}
}
