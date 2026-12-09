package aoc2026

import sol "solutions"

DaySolution :: struct {
	part_1:     proc(input: ^string) -> int,
	part_2:     proc(input: ^string) -> int,
	input_file: string,
}

solutions: []DaySolution : {DaySolution{sol.day_01_part_1, sol.day_01_part_2, "./input/day_01"}}
