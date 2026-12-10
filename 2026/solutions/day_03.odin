package solutions

import "core:testing"

day_03_part_1 :: proc(input: string) -> int {
	return 0
}

day_03_part_2 :: proc(input: string) -> int {
	return 0
}

// --------------------------------------
// Test code

@(test)
test_day_03_part_1 :: proc(t: ^testing.T) {
	test_input_03: []string = {
		"""
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """,
		"""
    .##..
    .##.#
    .....
    #.##.
    ..##.
    """,
		"""
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """,
		"""
    #####
    #####
    #####
    #####
    #####
    """,
	}
	expected: []int = {1, 2, 5, 30}

	for test, i in test_input_03 {
		testing.expect_value(t, day_03_part_1(test), expected[i])
	}
}
