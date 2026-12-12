package aoc2026

import sol "solutions"

DaySolution :: struct {
	day:        uint,
	part_1:     proc(input: string) -> int,
	part_2:     proc(input: string) -> int,
	input_file: string,
}

solutions: []DaySolution : {
	DaySolution{1, sol.day_01_part_1, sol.day_01_part_2, "./input/day_01"},
	DaySolution{2, sol.day_02_part_1, sol.day_02_part_2, "./input/day_02"},
	DaySolution{3, sol.day_03_part_1, sol.day_03_part_2, "./input/day_03"},
	DaySolution{4, sol.day_04_part_1, sol.day_04_part_2, "./input/day_04"},
	DaySolution{5, sol.day_05_part_1, sol.day_05_part_2, "./input/day_05"},
}
